import 'dart:io';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import 'package:tracking/config/env.dart';
import 'package:tracking/models/auth_model.dart';
import 'package:tracking/utils/http_helper.dart';

class AuthService {
  static const String tokenKey = 'token';

  /// Satu instance secure storage untuk Android (Keystore) & iOS (Keychain).
  static const FlutterSecureStorage storage = FlutterSecureStorage(
    aOptions: AndroidOptions(),
    iOptions: IOSOptions(accessibility: KeychainAccessibility.first_unlock),
  );

  Future<void> authRegister(Map<String, String> body) async {
    String? token;
    try {
      // Backend saat ini menyimpan FCM registration token. API pengganti
      // (`register()` + `onRegistered`) mengembalikan Firebase Installation ID
      // yang berbeda formatnya, jadi migrasi harus dilakukan bersama backend.
      token = await FirebaseMessaging.instance
          // ignore: deprecated_member_use
          .getToken()
          .timeout(const Duration(seconds: 10));
    } catch (_) {
      // Token FCM bisa gagal didapat (mis. simulator iOS tanpa APNs),
      // registrasi tetap dilanjutkan tanpa device token.
      token = null;
    }

    final payload = {...body, 'token': ?token};
    final response = await http
        .post(apiUri('/auth/signup'), body: payload)
        .timeout(kRequestTimeout);

    decodeResponse(response);
  }

  Future<AuthModelProps> authLogin(Map<String, String> body) async {
    final response = await http
        .post(apiUri('/auth/signin'), body: body)
        .timeout(kRequestTimeout);

    final auth = AuthModelProps.fromJson(decodeResponse(response));
    if (auth.data.token.isEmpty) {
      throw const HttpException('Token tidak ditemukan pada response login');
    }

    await storage.write(key: tokenKey, value: auth.data.token);

    return auth;
  }

  Future<void> authLogOut(BuildContext context) async {
    await storage.delete(key: tokenKey);
    if (!context.mounted) return;

    Navigator.pushNamedAndRemoveUntil(context, '/sign-in', (route) => false);
  }

  Future<void> authLoginChecked(BuildContext context) async {
    final token = await storage.read(key: tokenKey);
    if (token != null && token.isNotEmpty) return;
    if (!context.mounted) return;

    Navigator.pushNamedAndRemoveUntil(context, '/sign-in', (route) => false);
  }

  Future<Map<String, String>> authTokenHeaders(String contentType) async {
    final token = await storage.read(key: tokenKey);
    if (token == null || token.isEmpty) {
      throw const HttpException('Sesi berakhir, silakan login kembali');
    }

    const apiKey = Env.apiKey;

    final String typeHeader = switch (contentType) {
      'json' => 'application/x-www-form-urlencoded; charset=utf-8',
      _ => 'application/x-www-form-urlencoded; charset=utf-8',
    };

    return <String, String>{
      'Content-Type': typeHeader,
      'authorization': token,
      'x-tracker-api-key': apiKey,
    };
  }
}
