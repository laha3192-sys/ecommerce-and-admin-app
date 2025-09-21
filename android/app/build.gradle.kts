plugins {
    id("com.android.application")
    id("com.google.gms.google-services") // ✅ Google Services Plugin
    id("kotlin-android")
    id("dev.flutter.flutter-gradle-plugin") // ✅ Flutter Plugin
}

android {
    namespace = "com.example.e_commerce_and_admin_app"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_11
        targetCompatibility = JavaVersion.VERSION_11
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_11.toString()
    }

    defaultConfig {
        applicationId = "com.example.e_commerce_and_admin_app"
        minSdk = rootProject.extra["minSdkVersion"] as Int                       
        targetSdk = 34
        versionCode = 1
        versionName = "1.0"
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
