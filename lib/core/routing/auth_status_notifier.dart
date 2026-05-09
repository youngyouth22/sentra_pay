import 'package:flutter/foundation.dart';

enum AuthStatus { unknown, unauthenticated, authenticated }

class AuthStatusNotifier extends ChangeNotifier {
  AuthStatus _status;

  AuthStatusNotifier({AuthStatus initialStatus = AuthStatus.unknown})
      : _status = initialStatus;

  AuthStatus get status => _status;

  void updateStatus(AuthStatus newStatus) {
    if (_status != newStatus) {
      _status = newStatus;
      notifyListeners();
    }
  }

  void logout() {
    updateStatus(AuthStatus.unauthenticated);
  }

  void login() {
    updateStatus(AuthStatus.authenticated);
  }
}
