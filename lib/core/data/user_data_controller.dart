import 'package:flutter/foundation.dart';

import 'app_database.dart';
import 'auth_controller.dart';

/// Base class for every controller that keeps data of the signed-in user
/// (cart, addresses, settings...).
///
/// It does the same three steps for all of them:
///   1. notice when the user signs in or out,
///   2. empty the old user's data ([clearData]),
///   3. load the new user's data from the database ([loadData]).
abstract class UserDataController extends ChangeNotifier {
  UserDataController(this.auth, this.appDb) {
    auth.addListener(_onAuthChanged);
  }

  final AuthController auth;
  final AppDatabase appDb;

  /// The id of the signed-in user, or null when nobody is signed in.
  String? userId;

  // Every database job waits for the one before it, so they can never overlap.
  Future<void> _lastJob = Future.value();

  /// Completes when every load and save started so far has finished.
  Future<void> get ready => _lastJob;

  /// Empty everything this controller holds (a different user signed in).
  void clearData();

  /// Read this user's data from the database, then call notifyListeners().
  Future<void> loadData(String userId);

  /// Call once at startup, after `authController.init()`.
  Future<void> init() {
    _onAuthChanged();
    return _lastJob;
  }

  /// Runs [job] after the earlier jobs are finished and returns its result.
  /// A failed job is logged, and it does not stop the jobs after it.
  Future<T> enqueue<T>(Future<T> Function() job) {
    final result = _lastJob.then((_) => job());
    _lastJob = result.then((_) {}, onError: (Object error) {
      debugPrint('$runtimeType database error: $error');
    });
    return result;
  }

  void _onAuthChanged() {
    final id = auth.user?.id;
    if (id == userId) return;
    userId = id;
    clearData();
    notifyListeners();
    if (id != null) enqueue(() => loadData(id));
  }
}
