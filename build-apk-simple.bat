@echo off
echo ============================================
echo Construyendo APK para React Native 0.61.5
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

:: Navegar al directorio Android
cd android

echo Limpiando build anterior...
if exist app\build rmdir /s /q app\build
if exist build rmdir /s /q build

echo.
echo Configurando Gradle para React Native 0.61.5...
echo.

:: Intentar construir con configuración especial
echo Construyendo APK de debug...
call gradlew.bat assembleDebug --no-daemon --stacktrace --warning-mode all

echo.
echo Verificando resultado...
if exist app\build\outputs\apk\debug\app-debug.apk (
    echo.
    echo ============================================
    echo ¡APK construida exitosamente!
    echo ============================================
    echo.
    echo Ubicación completa del APK:
    echo %cd%\app\build\outputs\apk\debug\app-debug.apk
    echo.
    echo === INSTRUCCIONES DE INSTALACIÓN ===
    echo.
    echo Opción 1 - Usando ADB (requiere depuración USB):
    echo   adb install app\build\outputs\apk\debug\app-debug.apk
    echo.
    echo Opción 2 - Instalación manual:
    echo   1. Copia el archivo APK a tu dispositivo Android
    echo   2. En Android, abre el archivo APK
    echo   3. Permite la instalación de fuentes desconocidas
    echo   4. Instala la aplicación
    echo.
    echo ¡Listo! Tu APK está construida y lista para usar.
    echo.
) else (
    echo.
    echo ERROR: No se pudo construir el APK.
    echo.
    echo SOLUCIÓN ALTERNATIVA:
    echo 1. Descarga e instala Android Studio desde: https://developer.android.com/studio
    echo 2. Abre el proyecto en: %cd%\..
    echo 3. Usa el menú Build -^> Build Bundle(s) / APK(s) -^> Build APK(s)
    echo.
    echo O intenta ejecutar este script nuevamente.
    echo.
)

echo ============================================
echo Proceso completado.
echo ============================================
pause