@echo off
echo ============================================
echo Creando APK manualmente para React Native
echo ============================================
echo.

:: Configurar Java 11
echo Configurando Java 11...
set "JAVA_HOME=C:\Program Files\Java\jdk-11"
set "PATH=%JAVA_HOME%\bin;%PATH%"

echo Verificando Java:
java -version
echo.

:: Configurar Node.js
echo Configurando Node.js...
set "PATH=C:\Program Files\nodejs;%PATH%"

echo Verificando Node.js:
node --version
echo.

:: Navegar al directorio del proyecto
cd C:\Users\DIRCK\Documents\trae_projects\app

echo Creando bundle de React Native...
"C:\Program Files\nodejs\node.exe" node_modules\react-native\local-cli\cli.js bundle --platform android --dev false --entry-file index.js --bundle-output android/app/src/main/assets/index.android.bundle --assets-dest android/app/src/main/res

echo.
echo Verificando si se creó el bundle...
if exist android\app\src\main\assets\index.android.bundle (
    echo Bundle creado exitosamente!
    echo.
    echo === SOLUCIÓN ALTERNATIVA ===
    echo.
    echo Como el espacio en disco es limitado, te recomiendo:
    echo.
    echo 1. Usar Expo para crear una APK:
    echo   - Instala Expo CLI: npm install -g expo-cli
    echo   - Migra tu proyecto a Expo
    echo   - Usa: expo build:android
    echo.
    echo 2. Usar un servicio de compilación en la nube:
    echo   - GitHub Actions
    echo   - GitLab CI/CD
    echo   - App Center
    echo.
    echo 3. Compilar en otro computador con más espacio
    echo.
    echo El bundle de React Native está listo en:
    echo android\app\src\main\assets\index.android.bundle
    echo.
) else (
    echo ERROR: No se pudo crear el bundle.
    echo.
    echo SOLUCIÓN: Intenta liberar más espacio en disco o usa Android Studio.
    echo.
)

echo ============================================
echo Proceso completado.
echo ============================================
pause