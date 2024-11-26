import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStorage {
  static final _storage = FlutterSecureStorage(
    aOptions: AndroidOptions(
      encryptedSharedPreferences: true,
    ),
  );
  static const _keyAccessToken = 'accessToken';
  static const _keyRefreshToken = 'refreshToken';
  static const _keyUserId = 'userId';
  static const _keyFCMToken = 'fcmToken';
  static const _firstTimeAddIntake = 'firstTimeAddIntake';

  static Future setUserId(String accessToken) async {
    try {
      await _storage.write(key: _keyUserId, value: accessToken);
    } on PlatformException catch (e) {
      await _storage.deleteAll();
    }
  }

  static Future<String?> getUserId() async {
    try {
      final accessToken = await _storage.read(key: _keyUserId);
      return accessToken;
    } on PlatformException catch (e) {
      await _storage.deleteAll();
    }
  }

  static Future setAccessToken(String accessToken) async {
    try {
      await _storage.write(key: _keyAccessToken, value: accessToken);
    } on PlatformException catch (e) {
      await _storage.deleteAll();
    }
  }

  static Future<String?> getAccessToken() async {
    try {
      final accessToken = await _storage.read(key: _keyAccessToken);
      return accessToken;
    } on PlatformException catch (e) {
      await _storage.deleteAll();
    }
  }


  static Future setRefreshToken(String accessToken) async {
    try {
      await _storage.write(key: _keyRefreshToken, value: accessToken);
    } on PlatformException catch (e) {
      await _storage.deleteAll();
    }
  }

  static Future<String?> getRefreshToken() async {
    try {
      final accessToken = await _storage.read(key: _keyRefreshToken);
      return accessToken;
    } on PlatformException catch (e) {
      await _storage.deleteAll();
    }
  }


  static Future setFCMToken(String fcmToken) async {
    try {
      await _storage.write(key: _keyFCMToken, value: fcmToken);
    } on PlatformException catch (e) {
      await _storage.deleteAll();
    }
  }

  static Future<String?> getFCMToken() async {
    try {
      final accessToken = await _storage.read(key: _keyFCMToken);
      return accessToken;
    } on PlatformException catch (e) {
      await _storage.deleteAll();
    }
  }

  static Future setFirstTimeAddIntake(String addIntake) async {
    try {
      await _storage.write(key: _firstTimeAddIntake, value: addIntake);
    } on PlatformException catch (e) {
      await _storage.deleteAll();
    }
  }

  static Future<String?> getFirstTimeAddIntake() async {
    try {
      final addIntake = await _storage.read(key: _firstTimeAddIntake);
      return addIntake;
    } on PlatformException catch (e) {
      await _storage.deleteAll();
    }
  }


  static Future deleteAllData() => _storage.deleteAll();
}
