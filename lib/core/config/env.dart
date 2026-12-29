/// Konfigurasi environment yang dibaca saat compile.
///
/// Nilainya diisi lewat `--dart-define-from-file=.env.local` atau
/// `--dart-define-from-file=.env.prod` (lihat `Makefile`), sehingga cara yang
/// sama berlaku untuk Android maupun iOS dan file `.env` tidak ikut dibundel
/// sebagai asset di dalam aplikasi.
class Env {
  Env._();

  static const String apiKey = String.fromEnvironment('PUBLIC_API_KEY');
  static const String apiBase = String.fromEnvironment('PUBLIC_API_BASE');
  static const String apiBaseV1 = String.fromEnvironment('PUBLIC_API_BASE_V1');
  static const String apiBaseImage =
      String.fromEnvironment('PUBLIC_API_BASE_IMAGE');
  static const String nodeEnv = String.fromEnvironment('NODE_ENV');
}
