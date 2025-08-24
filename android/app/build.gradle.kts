import java.util.Properties
import java.io.FileInputStream

plugins {
    id("com.android.application")
    // Use the modern Kotlin Android plugin id matching settings.gradle.kts
    id("org.jetbrains.kotlin.android")
    id("dev.flutter.flutter-gradle-plugin")
}

val keystoreProperties = Properties()
val keystorePropertiesFile = rootProject.file("key.properties")
if (keystorePropertiesFile.exists()) {
    keystoreProperties.load(FileInputStream(keystorePropertiesFile))
}

val hasEnvKeystore = System.getenv("ANDROID_KEYSTORE_PATH")?.isNotBlank() == true
val hasPropsKeystore = (keystoreProperties["storeFile"] as String?)?.isNotBlank() == true
val hasReleaseKeystore = hasEnvKeystore || hasPropsKeystore

android {
    namespace = "com.example.verygoodcore.learn_money"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
    // AGP 8.7+ and Kotlin 2.1 require Java 17
    sourceCompatibility = JavaVersion.VERSION_17
    targetCompatibility = JavaVersion.VERSION_17
    }

    kotlinOptions {
    jvmTarget = JavaVersion.VERSION_17.toString()
    }

    defaultConfig {
        // TODO: Specify your own unique Application ID (https://developer.android.com/studio/build/application-id.html).
        applicationId = "com.example.verygoodcore.learn_money"
        // You can update the following values to match your application needs.
        // For more information, see: https://flutter.dev/to/review-gradle-config.
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    signingConfigs {
        if (hasReleaseKeystore) {
            create("release") {
                if (hasEnvKeystore) {
                    storeFile = file(System.getenv("ANDROID_KEYSTORE_PATH"))
                    keyAlias = System.getenv("ANDROID_KEYSTORE_ALIAS")
                    keyPassword = System.getenv("ANDROID_KEYSTORE_PRIVATE_KEY_PASSWORD")
                    storePassword = System.getenv("ANDROID_KEYSTORE_PASSWORD")
                } else {
                    keyAlias = keystoreProperties["keyAlias"] as String?
                    keyPassword = keystoreProperties["keyPassword"] as String?
                    storeFile = keystoreProperties["storeFile"]?.let { file(it) }
                    storePassword = keystoreProperties["storePassword"] as String?
                }
            }
        }
    }

    flavorDimensions += "default"
    productFlavors {
        create("production") {
            dimension = "default"
            applicationIdSuffix = ""
            manifestPlaceholders["appName"] = "Learn Money"
            // Use the release signing config for production builds when available;
            // otherwise fall back to debug signing for local builds.
            signingConfig = if (hasReleaseKeystore) {
                signingConfigs.getByName("release")
            } else {
                signingConfigs.getByName("debug")
            }
        }
        create("staging") {
            dimension = "default"
            applicationIdSuffix = ".stg"
            manifestPlaceholders["appName"] = "[STG] Learn Money"
            // Sign staging with the debug keystore for convenience
            signingConfig = signingConfigs.getByName("debug")
        }
        create("development") {
            dimension = "default"
            applicationIdSuffix = ".dev"
            manifestPlaceholders["appName"] = "[DEV] Learn Money"
            // Sign development with the debug keystore for convenience
            signingConfig = signingConfigs.getByName("debug")
        }
    }

    buildTypes {
        getByName("release") {
            isMinifyEnabled = true
            proguardFiles(
                getDefaultProguardFile("proguard-android.txt"),
                "proguard-rules.pro"
            )
        }
        getByName("debug") {
            // Use the default debug keystore; no explicit signing config needed.
        }
    }
}

flutter {
    source = "../.."
}

// No explicit Kotlin stdlib dependency is required; it's provided by the Kotlin Gradle plugin.
