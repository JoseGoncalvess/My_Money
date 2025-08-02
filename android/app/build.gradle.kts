// Importações podem ficar aqui.
import java.util.Properties
import java.io.FileInputStream

plugins {
    id("com.android.application")
    id("kotlin-android")
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "com.JGdev.my_money"
    compileSdk = 35
    ndkVersion = "27.0.12077973"

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_11
        targetCompatibility = JavaVersion.VERSION_11
    }

    kotlinOptions { jvmTarget = JavaVersion.VERSION_11.toString() }

    defaultConfig {
        applicationId = "com.JGdev.my_money"
        minSdk = 21
        targetSdk = 35
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    // --- BLOCO IMPORTANTE: A leitura do key.properties foi MOVIDA para AQUI! ---
    // Este arquivo (key.properties) deve estar em 'seu_projeto/android/key.properties'
    // E DEVE ser adicionado ao .gitignore!
    val keystoreProperties = Properties()
    val keystorePropertiesFile = rootProject.file("key.properties")

    if (keystorePropertiesFile.exists()) {
        keystoreProperties.load(FileInputStream(keystorePropertiesFile))
    } else {
        // Opcional: Adicione um log ou erro se o arquivo não for encontrado
        // Isso pode ajudar no debug se o problema for a localização do key.properties
        println("ATENÇÃO: Arquivo key.properties não encontrado em ${keystorePropertiesFile.absolutePath}")
    }
    // --- FIM DO BLOCO MOVIDO ---

    signingConfigs {
        create("release") {
            keyAlias = keystoreProperties["keyAlias"] as String
            keyPassword = keystoreProperties["keyPassword"] as String
            // --- ATENÇÃO: AQUI APONTAMOS PARA C:/dev/ + o nome do arquivo do key.properties ---
            storeFile = file("C:/dev/${keystoreProperties["storeFile"] as String}")
            storePassword = keystoreProperties["storePassword"] as String
        }
    }

    buildTypes {
        release {
            signingConfig = signingConfigs.getByName("release")
        }
    }
}

flutter { source = "../.." }