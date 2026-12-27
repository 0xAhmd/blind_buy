import 'package:flutter/foundation.dart';

import 'app_database.dart';
import 'auth_repository.dart';
import 'models.dart';

/// Holds the signed-in user for the whole app. Screens call these methods
/// and read [user]; they never talk to the repository directly.
class AuthController extends ChangeNotifier {
  AuthController(this._repository);

  final AuthRepository _repository;

  AppUser? _user;
  AppUser? get user => _user;
  bool get isSignedIn => _user != null;

  /// Call once before `runApp` to restore the last session.
  Future<void> init() async {
    _user = await _repository.restoreSession();
    notifyListeners();
  }

  Future<void> signUp({required String name, required String email, required String password}) async {
    _user = await _repository.signUp(name: name, email: email, password: password);
    notifyListeners();
  }

  Future<void> signIn({required String email, required String password, bool remember = true}) async {
    _user = await _repository.signIn(email: email, password: password, remember: remember);
    notifyListeners();
  }

  String get _signedInId {
    final user = _user;
    if (user == null) throw const AuthException('Please sign in again');
    return user.id;
  }

  Future<void> updateProfile({required String name, required String email}) async {
    _user = await _repository.updateProfile(userId: _signedInId, name: name, email: email);
    notifyListeners();
  }

  Future<void> changePassword({required String currentPassword, required String newPassword}) =>
      _repository.changePassword(userId: _signedInId, currentPassword: currentPassword, newPassword: newPassword);

  /// Deletes the account. Other controllers clear their data when the user becomes null.
  Future<void> deleteAccount(String password) async {
    await _repository.deleteAccount(userId: _signedInId, password: password);
    _user = null;
    notifyListeners();
  }

  Future<void> signOut() async {
    await _repository.signOut();
    _user = null;
    notifyListeners();
  }

  /// Returns the demo code (see [AuthRepository.requestPasswordReset]).
  Future<String> requestPasswordReset(String email) => _repository.requestPasswordReset(email);

  Future<void> verifyResetCode({required String email, required String code}) =>
      _repository.verifyResetCode(email: email, code: code);

  Future<void> resetPassword({required String email, required String code, required String newPassword}) =>
      _repository.resetPassword(email: email, code: code, newPassword: newPassword);
}

/// The one app-wide instance. To switch backend, change the repository here.
final authController = AuthController(LocalAuthRepository(appDatabase));
