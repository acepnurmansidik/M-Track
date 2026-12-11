# Cashy Tracking (M-Track)

Aplikasi mobile pencatatan keuangan pribadi untuk Android dan iOS, dibuat dengan Flutter. Pengguna bisa mencatat pemasukan dan pengeluaran, mengelola beberapa dompet/kartu, dan melihat statistik pengeluaran per kategori.

## Fitur

- **Autentikasi**: daftar dan masuk akun, sesi disimpan aman dengan `flutter_secure_storage`.
- **Dashboard**: ringkasan saldo, transaksi terbaru, dan pengeluaran per kategori.
- **Cashflow**: tambah, ubah (geser), dan hapus transaksi pemasukan/pengeluaran.
- **Dompet/kartu**: daftar dompet, detail saldo per dompet, dan kustomisasi tampilan kartu.
- **Statistik**: grafik pengeluaran per kategori dan periode (Syncfusion Charts).
- **Notifikasi**: push notification lewat Firebase Cloud Messaging.
- **Profil & keamanan**: lihat profil dan ganti PIN.

## Teknologi

| Bagian | Paket |
| --- | --- |
| State management | `flutter_bloc` (Cubit) |
| HTTP | `http` |
| Penyimpanan aman | `flutter_secure_storage` |
| Grafik | `syncfusion_flutter_charts` |
| Push notification | `firebase_core`, `firebase_messaging` |
| UI | `google_fonts`, `shimmer`, `lottie`, `carousel_slider`, `pretty_qr_code` |

## Struktur folder

```
lib/
├── config/      # Env: konfigurasi environment (API base URL, API key)
├── cubit/       # Cubit yang dipakai lintas halaman
├── models/      # Model data dari API
├── pages/       # Halaman (auth, dashboard, cards, statistic, setting, form)
├── services/    # Pemanggilan REST API per domain
├── utils/       # Helper HTTP, widget & style umum
├── widgets/     # Komponen UI reusable
├── skelaton/    # Tampilan loading (skeleton)
└── failed_item/ # Tampilan saat data gagal dimuat
```

## Persyaratan

- Flutter 3.50+ (Dart 3.10+)
- **JDK 21+** untuk build Android (lint di Android Gradle Plugin 9 gagal di JDK 17):
  ```bash
  flutter config --jdk-dir=/path/ke/jdk-21-atau-lebih-baru
  ```
- Xcode + CocoaPods untuk build iOS (hanya di macOS)
- Backend API Cashy Tracking yang sedang berjalan

## Environment

Konfigurasi API disimpan di file env di root project:

| File | Dipakai untuk |
| --- | --- |
| `.env.local` | Development, backend di mesin lokal |
| `.env.prod` | Production |
| `.env.example` | Template, salin untuk membuat file di atas |

Isi variabelnya:

```env
PUBLIC_API_KEY=            # API key, dikirim sebagai header x-tracker-api-key
PUBLIC_API_BASE=           # Base URL server
PUBLIC_API_BASE_V1=        # Base URL API v1 (dipakai untuk semua request)
PUBLIC_API_BASE_IMAGE=     # Base URL gambar
NODE_ENV=development
```

File env dibaca **saat compile** lewat `--dart-define-from-file`, bukan dibundel sebagai asset. Cara ini sama untuk Android dan iOS. Nilainya dibaca di `lib/config/env.dart`. Karena itu, setelah mengubah file env, aplikasi harus di-build/dijalankan ulang (hot reload tidak cukup).

Catatan URL lokal:
- Emulator Android: `http://10.0.2.2:<port>` mengarah ke `localhost` di komputer.
- Simulator iOS: pakai `http://localhost:<port>` atau `http://127.0.0.1:<port>`.
- HP fisik: pakai IP LAN komputer, misalnya `http://192.168.1.10:<port>`.

Di Android, HTTP tanpa TLS (`http://`) otomatis diizinkan hanya jika URL API di env memakai `http://`. Build production dengan `https://` tetap memblokir HTTP biasa. Di iOS, koneksi ke alamat IP dan `localhost` sudah diizinkan oleh App Transport Security.

## Menjalankan & build

Semua perintah ada di `Makefile`. Ketik `make` untuk melihat daftarnya.

### Jalankan aplikasi

```bash
make run-local     # debug, pakai .env.local
make run-prod      # release, pakai .env.prod
```

Di VS Code, pilih konfigurasi **tracking (local)** atau **tracking (prod, release mode)** di panel Run & Debug.

### Build lokal (`.env.local`)

```bash
make build-local       # Android APK  -> build/app/outputs/flutter-apk/app-release.apk
make build-local-ios   # iOS app      -> build/ios/iphoneos/Runner.app
```

### Build production (`.env.prod`)

```bash
make build-prod        # Android APK  -> build/app/outputs/flutter-apk/app-release.apk
make build-prod-aab    # Android AAB  -> build/app/outputs/bundle/release/app-release.aab
make build-prod-ios    # iOS app      -> build/ios/iphoneos/Runner.app
make build-prod-ipa    # iOS IPA      -> build/ios/ipa/
```

Build production otomatis ditolak jika ada nilai `PUBLIC_*` yang kosong di `.env.prod`, dan memberi peringatan jika URL API masih `http://`.

Argumen tambahan Flutter bisa dikirim lewat `FLAGS`:

```bash
make build-prod FLAGS="--build-name=1.0.1 --build-number=2"
make build-prod FLAGS="--split-per-abi"
make build-local-ios FLAGS="--no-codesign"
```

Tanpa `make`, perintah setaranya:

```bash
flutter build apk --release --dart-define-from-file=.env.prod
flutter build ipa --release --dart-define-from-file=.env.prod
```

## Firebase

Konfigurasi Firebase ada di `lib/firebase_options.dart`, `android/app/google-services.json`, dan `ios/Runner/GoogleService-Info.plist`. Saat ini kedua environment memakai project Firebase yang sama.
