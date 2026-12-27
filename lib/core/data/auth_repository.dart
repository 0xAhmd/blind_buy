import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:sqflite/sqflite.dart';

import 'app_database.dart';
import 'models.dart';

/// Error with a message that is safe to show to the user.
class AuthException implements Exception {
  const AuthException(this.message);

  final String message;

  @override
  String toString() => message;
}

/// Everything the app needs from an auth backend.
/// [LocalAuthRepository] stores accounts in the local SQLite database. To use a real backend later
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

  /// Changes the name and email of the signed-in user.
  Future<AppUser> updateProfile({required String userId, required String name, required String email});

  Future<void> changePassword({required String userId, required String currentPassword, required String newPassword});

  /// Deletes the account and everything saved for it (cart, wishlist, orders, addresses, cards).
  Future<void> deleteAccount({required String userId, required String password});

  Future<void> verifyResetCode({required String email, required String code});

  Future<void> resetPassword({required String email, required String code, required String newPassword});
}

class LocalAuthRepository implements AuthRepository {
  LocalAuthRepository(this._appDb);

  static const _sessionKey = 'session_user_id';

  final AppDatabase _appDb;
  final _random = Random.secure();

  // Reset codes only live in memory, so they disappear when the app closes.
  final Map<String, String> _resetCodes = {};

  Future<Database> get _db => _appDb.database;

  // ---- helpers ------------------------------------------------------------

  String _normalize(String email) => email.trim().toLowerCase();

  String _newSalt() => base64UrlEncode(List<int>.generate(16, (_) => _random.nextInt(256)));

  /// Passwords are never stored: only a salted SHA-256 hash.
  String _hash(String password, String salt) => sha256.convert(utf8.encode('$salt:$password')).toString();

  AppUser _toUser(Map<String, Object?> row) =>
      AppUser(id: row['id'] as String, name: row['name'] as String, email: row['email'] as String);

  Future<Map<String, Object?>> _findByEmail(String email) async {
    final rows = await (await _db).query('users', where: 'email = ?', whereArgs: [_normalize(email)], limit: 1);
    if (rows.isEmpty) throw const AuthException('No account found for this email');
    return rows.first;
  }

  Future<void> _saveSession(String userId) async {
    await (await _db).insert(
      'app_meta',
      {'key': _sessionKey, 'value': userId},
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<void> _clearSession() async {
    await (await _db).delete('app_meta', where: 'key = ?', whereArgs: [_sessionKey]);
  }

  // ---- AuthRepository -----------------------------------------------------

  @override
  Future<AppUser?> restoreSession() async {
    final db = await _db;
    final meta = await db.query('app_meta', where: 'key = ?', whereArgs: [_sessionKey], limit: 1);
    if (meta.isEmpty) return null;
    final users = await db.query('users', where: 'id = ?', whereArgs: [meta.first['value']], limit: 1);
    return users.isEmpty ? null : _toUser(users.first);
  }

  @override
  Future<AppUser> signUp({required String name, required String email, required String password}) async {
    final db = await _db;
    final existing = await db.query('users', columns: ['id'], where: 'email = ?', whereArgs: [_normalize(email)], limit: 1);
    if (existing.isNotEmpty) {
      throw const AuthException('An account with this email already exists');
    }
    final salt = _newSalt();
    final user = <String, Object?>{
      'id': DateTime.now().microsecondsSinceEpoch.toString(),
      'name': name.trim(),
      'email': _normalize(email),
      'salt': salt,
      'hash': _hash(password, salt),
      'created_at': DateTime.now().millisecondsSinceEpoch,
    };
    await db.insert('users', user);
    await _saveSession(user['id'] as String);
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
      await _clearSession();
    }
    return _toUser(user);
  }

  @override
  Future<void> signOut() => _clearSession();

  Future<Map<String, Object?>> _findById(String userId) async {
    final rows = await (await _db).query('users', where: 'id = ?', whereArgs: [userId], limit: 1);
    if (rows.isEmpty) throw const AuthException('Account not found');
    return rows.first;
  }

  @override
  Future<AppUser> updateProfile({required String userId, required String name, required String email}) async {
    final db = await _db;
    final taken = await db.query(
      'users',
      columns: ['id'],
      where: 'email = ? AND id != ?',
      whereArgs: [_normalize(email), userId],
      limit: 1,
    );
    if (taken.isNotEmpty) throw const AuthException('An account with this email already exists');
    await db.update(
      'users',
      {'name': name.trim(), 'email': _normalize(email)},
      where: 'id = ?',
      whereArgs: [userId],
    );
    return _toUser(await _findById(userId));
  }

  @override
  Future<void> changePassword({
    required String userId,
    required String currentPassword,
    required String newPassword,
  }) async {
    final user = await _findById(userId);
    if (_hash(currentPassword, user['salt'] as String) != user['hash']) {
      throw const AuthException('Current password is incorrect');
    }
    final salt = _newSalt();
    await (await _db).update(
      'users',
      {'salt': salt, 'hash': _hash(newPassword, salt)},
      where: 'id = ?',
      whereArgs: [userId],
    );
  }

  @override
  Future<void> deleteAccount({required String userId, required String password}) async {
    final user = await _findById(userId);
    if (_hash(password, user['salt'] as String) != user['hash']) {
      throw const AuthException('Incorrect password');
    }
    final db = await _db;
    // Foreign keys are ON, so this also deletes the user's cart, wishlist, orders, addresses and cards.
    await db.delete('users', where: 'id = ?', whereArgs: [userId]);
    await db.delete('app_meta', where: 'key LIKE ?', whereArgs: ['pref_%_$userId']);
    await _clearSession();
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
    final user = await _findByEmail(email);
    final salt = _newSalt();
    await (await _db).update(
      'users',
      {'salt': salt, 'hash': _hash(newPassword, salt)},
      where: 'id = ?',
      whereArgs: [user['id']],
    );
    _resetCodes.remove(_normalize(email));
  }
}
