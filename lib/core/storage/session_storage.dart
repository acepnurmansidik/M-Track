import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Penyimpanan token sesi login di Android (Keystore) & iOS (Keychain).
class SessionStorage {
  SessionStorage._();

  static const String _tokenKey = 'token';

  static const FlutterSecureStorage _storage = FlutterSecureStorage(
    aOptions: AndroidOptions(),
    iOptions: IOSOptions(accessibility: KeychainAccessibility.first_unlock),
  );

  static Future<String?> readToken() => _storage.read(key: _tokenKey);

  static Future<void> writeToken(String token) =>
      _storage.write(key: _tokenKey, value: token);

  static Future<void> deleteToken() => _storage.delete(key: _tokenKey);
}
