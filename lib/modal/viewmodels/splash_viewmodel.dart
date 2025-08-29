import 'package:flutter/foundation.dart';

import '../../service/auth_service.dart';
import '../../service/di/locator.dart';



class SplashViewModel extends ChangeNotifier {
  final _auth = locator<AuthService>();
  bool checking = true;
  bool loggedIn = false;

  Future<void> init() async {
    checking = true;
    notifyListeners();
    await Future.delayed(const Duration(milliseconds: 600));
    loggedIn = _auth.isLoggedIn();
    checking = false;
    notifyListeners();
  }
}
