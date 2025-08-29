import 'dart:async';

import '../modal/user.dart';
import 'storage_service.dart';

class AuthService {
  final StorageService storage;
  AuthService({required this.storage});

  // Mocked: send OTP and "start session" (without verifying yet).
  Future<void> requestOtp({required String phone}) async {
    await Future.delayed(const Duration(milliseconds: 700));
    await storage.savePhone(phone);
    // Here you’d trigger FirebaseAuth.instance.verifyPhoneNumber(...)
  }

  // Mock OTP: accept only 123456
  Future<User?> verifyOtp({required String code}) async {
    await Future.delayed(const Duration(milliseconds: 700));
    if (code == '123456') {
      final user = User(id: 'u_${DateTime.now().millisecondsSinceEpoch}', phone: storage.readPhone() ?? '');
      await storage.saveToken('token_${user.id}');
      return user;
    }
    return null;
  }

  bool isLoggedIn() => storage.readToken() != null;

  Future<User?> currentUser() async {
    final token = storage.readToken();
    if (token == null) return null;
    return User(id: token.replaceFirst('token_', ''), phone: storage.readPhone() ?? '');
  }

  Future<void> logout() async {
    await storage.clearToken();
  }
}
