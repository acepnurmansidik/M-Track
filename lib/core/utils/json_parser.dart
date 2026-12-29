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
