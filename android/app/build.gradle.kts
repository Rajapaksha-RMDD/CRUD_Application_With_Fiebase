plugins {
    id("com.android.application")
    id("kotlin-android")
    id("dev.flutter.flutter-gradle-plugin")
    id("com.google.gms.google-services")
}

android {
    namespace = "com.example.student_management_interface"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    kotlinOptions {
        // Fix: Use a simple string "17" to avoid the deprecation warning
        jvmTarget = "17"
    }

    defaultConfig {
        applicationId = "com.example.student_management_interface"

        // Fix: Firebase requires at least minSdk 23 to function correctly
        minSdk = flutter.minSdkVersion

        // Fix: Use targetSdkVersion instead of targetSdk to resolve the reference error
        targetSdk = flutter.targetSdkVersion

        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    buildTypes {
        release {
            signingConfig = signingConfigs.getByName("debug")
        }
    }
}

flutter {
    source = "../.."
}
