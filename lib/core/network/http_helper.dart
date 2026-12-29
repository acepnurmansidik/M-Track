import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:tracking/config/env.dart';

/// Batas waktu setiap request agar UI tidak menggantung (hang) ketika
/// jaringan lambat atau server tidak merespon.
const Duration kRequestTimeout = Duration(seconds: 20);

/// Membentuk [Uri] dari `PUBLIC_API_BASE_V1` + [path].
Uri apiUri(String path) {
  const baseUrl = Env.apiBaseV1;
  if (baseUrl.isEmpty) {
    throw const HttpException(
      'PUBLIC_API_BASE_V1 kosong. Jalankan lewat `make run-local` atau '
      'tambahkan --dart-define-from-file=.env.local',
    );
  }
  return Uri.parse('$baseUrl$path');
}

/// Decode body response menjadi `Map` dengan aman.
///
/// Melempar [HttpException] jika body bukan JSON object atau API mengembalikan
/// `success: false`, sehingga error bisa ditangkap oleh cubit dan tidak
/// menyebabkan crash.
Map<String, dynamic> decodeResponse(http.Response response) {
  dynamic data;
  try {
    data = json.decode(response.body);
  } on FormatException {
    throw HttpException(
      'Response tidak valid dari server (status ${response.statusCode})',
    );
  }

  if (data is! Map<String, dynamic>) {
    throw HttpException(
      'Format response tidak dikenali (status ${response.statusCode})',
    );
  }

  if (data['success'] == false ||
      response.statusCode < 200 ||
      response.statusCode >= 300) {
    throw HttpException(
      data['message']?.toString() ??
          'Request gagal (status ${response.statusCode})',
    );
  }

  return data;
}

/// Konversi nilai JSON (int/double/String/null) ke `int` tanpa melempar error.
int parseInt(dynamic value, {int fallback = 0}) {
  if (value is int) return value;
  if (value is num) return value.toInt();
  if (value is String) return int.tryParse(value) ?? fallback;
  return fallback;
}

/// Konversi nilai JSON ke `String` tanpa melempar error.
String parseString(dynamic value, {String fallback = ''}) {
  if (value == null) return fallback;
  return value.toString();
}

/// Konversi nilai JSON ke `bool` tanpa melempar error.
bool parseBool(dynamic value, {bool fallback = false}) {
  if (value is bool) return value;
  if (value is String) return value.toLowerCase() == 'true';
  if (value is num) return value != 0;
  return fallback;
}

/// Konversi nilai JSON ke `List` tanpa melempar error.
List<dynamic> parseList(dynamic value) => value is List ? value : const [];

/// Konversi nilai JSON ke `Map` tanpa melempar error.
Map<String, dynamic> parseMap(dynamic value) =>
    value is Map<String, dynamic> ? value : <String, dynamic>{};
