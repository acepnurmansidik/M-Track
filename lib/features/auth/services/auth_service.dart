import 'dart:io';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:http/http.dart' as http;
import 'package:tracking/core/network/http_helper.dart';
import 'package:tracking/core/storage/session_storage.dart';
import 'package:tracking/features/auth/models/auth_model.dart';

class AuthService {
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

    await SessionStorage.writeToken(auth.data.token);

    return auth;
  }

  Future<void> authLogOut() => SessionStorage.deleteToken();

  /// `true` jika ada token login yang tersimpan di perangkat.
  Future<bool> hasSession() async {
    final token = await SessionStorage.readToken();
    return token != null && token.isNotEmpty;
  }
}
