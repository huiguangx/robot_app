plugins {
    id("com.android.application")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "com.magiclab.robot"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    defaultConfig {
        applicationId = "com.magiclab.robot"
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    // Two-dimension flavors:
    //   device × env  →  phone/pad  ×  dev/staging/prod  =  6 variants.
    //
    // Gradle concatenates the dimensions (in the order declared below) to form
    // the variant name Flutter's --flavor expects, e.g. `phoneDev`, `padProd`.
    // applicationIdSuffix is also concatenated: a pad+dev build resolves to
    // com.magiclab.robot.pad.dev, so all six variants can coexist on one
    // device.
    //
    // Launcher label is built from two manifest placeholders combined in
    // AndroidManifest.xml:
    //   android:label="${appName}${envLabel}"
    //   - device dimension owns ${appName}: "MagicLab" or "MagicLab Pad"
    //   - env    dimension owns ${envLabel}: " DEV" / " Beta" / "" (prod)
    //
    // Keep these flavor names in sync with the Dart entrypoints
    // (`main_<device>_<env>.dart`) and the --flavor argument.
    flavorDimensions += listOf("device", "env")
    productFlavors {
        // ---- device dimension ----
        create("phone") {
            dimension = "device"
            // No suffix — phone owns the bare applicationId.
            manifestPlaceholders["appName"] = "MagicLab"
        }
        create("pad") {
            dimension = "device"
            applicationIdSuffix = ".pad"
            manifestPlaceholders["appName"] = "MagicLab Pad"
        }

        // ---- env dimension ----
        create("dev") {
            dimension = "env"
            applicationIdSuffix = ".dev"
            manifestPlaceholders["envLabel"] = " DEV"
        }
        create("staging") {
            dimension = "env"
            applicationIdSuffix = ".staging"
            manifestPlaceholders["envLabel"] = " Beta"
        }
        create("prod") {
            dimension = "env"
            manifestPlaceholders["envLabel"] = ""
        }
    }

    buildTypes {
        release {
            // TODO: Add your own signing config for the release build.
            // Signing with the debug keys for now, so `flutter run --release` works.
            signingConfig = signingConfigs.getByName("debug")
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
