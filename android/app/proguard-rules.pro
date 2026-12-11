# Aturan tambahan R8 untuk build release.
# Flutter & plugin Firebase sudah menyertakan consumer rules masing-masing.

# flutter_secure_storage (Android Keystore / Tink)
-keep class com.google.crypto.tink.** { *; }
-dontwarn com.google.errorprone.annotations.**
-dontwarn javax.annotation.**
