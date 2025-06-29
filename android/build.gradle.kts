plugins {
    id("com.android.application")
    id("org.jetbrains.kotlin.android")
    id("com.google.gms.google-services") // ✅ Enables Firebase services
}

android {
    namespace = "com.example.unihive" // 🔁 Replace with your actual package if different
    compileSdk = 34

    defaultConfig {
        applicationId = "com.example.unihive" // 🔁 Must match your Firebase and AndroidManifest.xml
        minSdk = 21
        targetSdk = 34
        versionCode = 1
        versionName = "1.0"
    }

    buildTypes {
        release {
            isMinifyEnabled = false
            proguardFiles(
                getDefaultProguardFile("proguard-android-optimize.txt"),
                "proguard-rules.pro"
            )
        }
    }

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    kotlinOptions {
        jvmTarget = "17"
    }
}

dependencies {
    implementation("com.google.firebase:firebase-analytics-ktx") // ✅ Firebase Analytics SDK
    // Add other Firebase dependencies here if needed (e.g., Firestore, Auth)
}
