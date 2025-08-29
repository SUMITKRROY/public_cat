import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  late SharedPreferences _prefs;
  static const _keyToken = 'auth_token';
  static const _keyPhone = 'phone';

  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  Future<void> saveToken(String token) async => _prefs.setString(_keyToken, token);
  String? readToken() => _prefs.getString(_keyToken);
  Future<void> clearToken() async => _prefs.remove(_keyToken);

  Future<void> savePhone(String phone) async => _prefs.setString(_keyPhone, phone);
  String? readPhone() => _prefs.getString(_keyPhone);
}
