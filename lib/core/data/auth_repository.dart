import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'models.dart';

/// Error with a message that is safe to show to the user.
class AuthException implements Exception {
  const AuthException(this.message);

  final String message;

  @override
  String toString() => message;
}

/// Everything the app needs from an auth backend.
/// [LocalAuthRepository] stores accounts on the device. To use a real backend later
/// (Supabase, Firebase...), write another class that implements this and swap it
/// in `auth_controller.dart`. No screen has to change.
abstract class AuthRepository {
  /// The user saved from the last session, or null.
  Future<AppUser?> restoreSession();

  Future<AppUser> signUp({required String name, required String email, required String password});

  /// With [remember] false the session ends when the app is closed.
  Future<AppUser> signIn({required String email, required String password, bool remember = true});

  Future<void> signOut();

  /// Starts a password reset and returns the one-time code.
  /// A real backend would email the code instead of returning it.
  Future<String> requestPasswordReset(String email);

  Future<void> verifyResetCode({required String email, required String code});

  Future<void> resetPassword({required String email, required String code, required String newPassword});
}

class LocalAuthRepository implements AuthRepository {
  static const _usersKey = 'auth_users';
  static const _sessionKey = 'auth_session_user_id';

  final _random = Random.secure();

  // Reset codes only live in memory, so they disappear when the app closes.
  final Map<String, String> _resetCodes = {};

  Future<SharedPreferences> get _prefs => SharedPreferences.getInstance();

  // ---- storage helpers ----------------------------------------------------

  Future<List<Map<String, dynamic>>> _readUsers() async {
    final raw = (await _prefs).getString(_usersKey);
    if (raw == null) return [];
    return (jsonDecode(raw) as List).map((e) => Map<String, dynamic>.from(e as Map)).toList();
  }

  Future<void> _writeUsers(List<Map<String, dynamic>> users) async {
    await (await _prefs).setString(_usersKey, jsonEncode(users));
  }

  Future<void> _saveSession(String userId) async {
    await (await _prefs).setString(_sessionKey, userId);
  }

  String _normalize(String email) => email.trim().toLowerCase();

  String _newSalt() => base64UrlEncode(List<int>.generate(16, (_) => _random.nextInt(256)));

  /// Passwords are never stored: only a salted SHA-256 hash.
  String _hash(String password, String salt) => sha256.convert(utf8.encode('$salt:$password')).toString();

  AppUser _toUser(Map<String, dynamic> map) =>
      AppUser(id: map['id'] as String, name: map['name'] as String, email: map['email'] as String);

  Future<Map<String, dynamic>> _findByEmail(String email) async {
    final users = await _readUsers();
    final match = users.where((u) => u['email'] == _normalize(email));
    if (match.isEmpty) throw const AuthException('No account found for this email');
    return match.first;
  }

  // ---- AuthRepository -----------------------------------------------------

  @override
  Future<AppUser?> restoreSession() async {
    final id = (await _prefs).getString(_sessionKey);
    if (id == null) return null;
    final users = await _readUsers();
    final match = users.where((u) => u['id'] == id);
    return match.isEmpty ? null : _toUser(match.first);
  }

  @override
  Future<AppUser> signUp({required String name, required String email, required String password}) async {
    final users = await _readUsers();
    if (users.any((u) => u['email'] == _normalize(email))) {
      throw const AuthException('An account with this email already exists');
    }
    final salt = _newSalt();
    final user = {
      'id': DateTime.now().microsecondsSinceEpoch.toString(),
      'name': name.trim(),
      'email': _normalize(email),
      'salt': salt,
      'hash': _hash(password, salt),
    };
    await _writeUsers([...users, user]);
    await _saveSession(user['id']!);
    return _toUser(user);
  }

  @override
  Future<AppUser> signIn({required String email, required String password, bool remember = true}) async {
    final user = await _findByEmail(email);
    if (_hash(password, user['salt'] as String) != user['hash']) {
      throw const AuthException('Incorrect password');
    }
    if (remember) {
      await _saveSession(user['id'] as String);
    } else {
      await (await _prefs).remove(_sessionKey);
    }
    return _toUser(user);
  }

  @override
  Future<void> signOut() async {
    await (await _prefs).remove(_sessionKey);
  }

  @override
  Future<String> requestPasswordReset(String email) async {
    await _findByEmail(email); // throws if there is no such account
    final code = (10000 + _random.nextInt(90000)).toString(); // 5 digits
    _resetCodes[_normalize(email)] = code;
    return code;
  }

  @override
  Future<void> verifyResetCode({required String email, required String code}) async {
    if (_resetCodes[_normalize(email)] != code) {
      throw const AuthException('Invalid code');
    }
  }

  @override
  Future<void> resetPassword({required String email, required String code, required String newPassword}) async {
    await verifyResetCode(email: email, code: code);
    final users = await _readUsers();
    final index = users.indexWhere((u) => u['email'] == _normalize(email));
    if (index < 0) throw const AuthException('No account found for this email');
    final salt = _newSalt();
    users[index]['salt'] = salt;
    users[index]['hash'] = _hash(newPassword, salt);
    await _writeUsers(users);
    _resetCodes.remove(_normalize(email));
  }
}
