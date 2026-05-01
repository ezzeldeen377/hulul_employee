import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:injectable/injectable.dart';

@singleton
class CacheService {
  final FlutterSecureStorage _storage;

  CacheService() : _storage = const FlutterSecureStorage();

  static const String _onboardingKey = 'onboarding_completed';
  static const String _tokenKey = 'auth_token';
  static const String _userKey = 'user_data';

  Future<void> setOnboardingCompleted() async {
    await _storage.write(key: _onboardingKey, value: 'true');
  }

  Future<bool> isOnboardingCompleted() async {
    try {
      final value = await _storage.read(key: _onboardingKey);
      return value == 'true';
    } catch (_) {
      return false;
    }
  }

  Future<void> setToken(String token) async {
    await _storage.write(key: _tokenKey, value: token);
  }

  Future<String?> getToken() async {
    return await _storage.read(key: _tokenKey);
  }

  Future<void> setUser(String userJson) async {
    await _storage.write(key: _userKey, value: userJson);
  }

  Future<String?> getUser() async {
    return await _storage.read(key: _userKey);
  }

  Future<void> clearSession() async {
    await _storage.delete(key: _tokenKey);
    await _storage.delete(key: _userKey);
  }
}
