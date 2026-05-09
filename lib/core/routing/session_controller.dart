import 'package:flutter/foundation.dart';
import '../../features/auth/domain/entities/user_session.dart';
import '../local_storage/local_storage_service.dart';

class SessionController extends ChangeNotifier {
  final LocalStorageService _storageService;
  UserSession? _userSession;

  SessionController(this._storageService) {
    _loadSession();
  }

  UserSession? get userSession => _userSession;

  bool get isAuthenticated => _userSession != null;

  void _loadSession() {
    _userSession = _storageService.getUserSession();
    if (_userSession != null) {
      notifyListeners();
    }
  }

  Future<void> setSession(UserSession session) async {
    _userSession = session;
    await _storageService.cacheUserSession(session);
    notifyListeners();
  }

  Future<void> clearSession() async {
    _userSession = null;
    await _storageService.clearUserSession();
    notifyListeners();
  }
}
