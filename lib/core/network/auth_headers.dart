import 'dart:io';

import 'package:tracking/core/config/env.dart';
import 'package:tracking/core/storage/session_storage.dart';

/// Header untuk request yang membutuhkan login.
///
/// Melempar [HttpException] jika belum ada sesi login yang tersimpan.
Future<Map<String, String>> authHeaders() async {
  final token = await SessionStorage.readToken();
  if (token == null || token.isEmpty) {
    throw const HttpException('Sesi berakhir, silakan login kembali');
  }

  return <String, String>{
    'Content-Type': 'application/x-www-form-urlencoded; charset=utf-8',
    'authorization': token,
    'x-tracker-api-key': Env.apiKey,
  };
}
