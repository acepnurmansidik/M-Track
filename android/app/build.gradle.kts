import java.util.Base64

plugins {
    id("com.android.application")
    id("com.google.gms.google-services")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

// Nilai dari --dart-define-from-file (.env.local / .env.prod) diteruskan Flutter
// ke Gradle sebagai property "dart-defines" (base64, dipisah koma).
val dartDefines: Map<String, String> =
    (project.findProperty("dart-defines") as String?)
        ?.split(",")
        ?.filter { it.isNotBlank() }
        ?.associate {
            val pair = String(Base64.getDecoder().decode(it)).split("=", limit = 2)
            pair[0] to pair.getOrElse(1) { "" }
        } ?: emptyMap()

// Izinkan HTTP biasa (cleartext) hanya jika API di env memakai http://,
// misalnya backend lokal di 10.0.2.2. Build prod dengan https tetap diblokir.
val allowCleartext = dartDefines
    .filterKeys { it.startsWith("PUBLIC_API_BASE") }
    .values.any { it.startsWith("http://") }

android {
    namespace = "com.example.tracking"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    defaultConfig {
        // TODO: Specify your own unique Application ID (https://developer.android.com/studio/build/application-id.html).
        applicationId = "com.example.tracking"
        // Firebase BoM 35 membutuhkan minimal Android 7.0 (API 24).
        minSdk = maxOf(24, flutter.minSdkVersion)
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
        manifestPlaceholders["usesCleartextTraffic"] = allowCleartext.toString()
    }

    buildTypes {
        release {
            // TODO: Add your own signing config for the release build.
            // Signing with the debug keys for now, so `flutter run --release` works.
            signingConfig = signingConfigs.getByName("debug")
            isMinifyEnabled = true
            isShrinkResources = true
            proguardFiles(
                getDefaultProguardFile("proguard-android-optimize.txt"),
                "proguard-rules.pro",
            )
        }
    }
}

kotlin {
    compilerOptions {
        jvmTarget = org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_17
    }
}

flutter {
    source = "../.."
}
