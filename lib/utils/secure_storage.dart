import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStorage {
  static final _storage = FlutterSecureStorage(
    aOptions: AndroidOptions(
      encryptedSharedPreferences: true,
    ),
  );
  static const _keyAccessDCPToken = 'accessDCPToken';
  static const _keyAccessDCPTokenExpiryTime = 'accessDCPTokenExpiryTime';

  static const _keyAccessNIFTToken = 'accessNIFTToken';
  static const _keyAccessNIFTTokenExpiryTime = 'accessNIFTTokenExpiryTime';

  static Future setAccessDCPTokenExpiryTime(String expiryTime) async {
    try {
      await _storage.write(
          key: _keyAccessDCPTokenExpiryTime, value: expiryTime);
    } on PlatformException catch (e) {
      await _storage.deleteAll();
    }
  }

  static Future<String?> getDCPAccessTokenExpiryTime() async {
    try {
      final accessToken =
          await _storage.read(key: _keyAccessDCPTokenExpiryTime);
      return accessToken;
    } on PlatformException catch (e) {
      await _storage.deleteAll();
    }
  }

  static Future setNIFTAccessTokenExpiryTime(String expiryTime) async {
    try {
      await _storage.write(
          key: _keyAccessNIFTTokenExpiryTime, value: expiryTime);
    } on PlatformException catch (e) {
      await _storage.deleteAll();
    }
  }

  static Future<String?> getNIFTAccessTokenExpiryTime() async {
    try {
      final accessToken =
          await _storage.read(key: _keyAccessNIFTTokenExpiryTime);
      return accessToken;
    } on PlatformException catch (e) {
      await _storage.deleteAll();
    }
  }

  static Future setDCPAccessToken(String accessToken) async {
    try {
      await _storage.write(key: _keyAccessDCPToken, value: accessToken);
    } on PlatformException catch (e) {
      await _storage.deleteAll();
    }
  }

  static Future<String?> getDCPAccessToken() async {
    try {
      final accessToken = await _storage.read(key: _keyAccessDCPToken);
      return accessToken;
    } on PlatformException catch (e) {
      await _storage.deleteAll();
    }
  }

  static Future setNIFTAccessToken(String accessToken) async {
    try {
      await _storage.write(key: _keyAccessNIFTToken, value: accessToken);
    } on PlatformException catch (e) {
      await _storage.deleteAll();
    }
  }

  static Future<String?> getNIFTAccessToken() async {
    try {
      final accessToken = await _storage.read(key: _keyAccessNIFTToken);
      return accessToken;
    } on PlatformException catch (e) {
      await _storage.deleteAll();
    }
  }

  static Future deleteAllData() => _storage.deleteAll();
}
