import 'package:flutter/foundation.dart';

import '../../service/auth_service.dart';
import '../../service/di/locator.dart';
import '../user.dart';

class AuthViewModel extends ChangeNotifier {
  final _auth = locator<AuthService>();

  String phone = '';
  String otp = '';
  bool sendingOtp = false;
  bool verifying = false;

  String? phoneError;
  String? otpError;

  void setPhone(String value) {
    phone = value;
    phoneError = null;
    notifyListeners();
  }

  void setOtp(String value) {
    otp = value;
    otpError = null;
    notifyListeners();
  }

  bool _isValidPhone(String p) {
    // basic: 10–15 digits
    final reg = RegExp(r'^\d{10,15}$');
    return reg.hasMatch(p);
  }

  Future<bool> sendOtp() async {
    if (!_isValidPhone(phone)) {
      phoneError = 'Enter a valid phone number (digits only).';
      notifyListeners();
      return false;
    }
    sendingOtp = true;
    notifyListeners();
    await _auth.requestOtp(phone: phone);
    sendingOtp = false;
    notifyListeners();
    return true;
  }

  Future<User?> confirmOtp() async {
    if (otp.length != 6) {
      otpError = 'Enter 6-digit OTP';
      notifyListeners();
      return null;
    }
    verifying = true;
    notifyListeners();
    final user = await _auth.verifyOtp(code: otp);
    verifying = false;
    if (user == null) {
      otpError = 'Invalid OTP. Try 123456 (mock).';
    }
    notifyListeners();
    return user;
  }

  Future<void> logout() => _auth.logout();
}
