@echo off
echo Construyendo APK con Java compatible para React Native 0.61.5...

:: Configurar variables de entorno temporalmente para usar Java 8 compatible
set JAVA_HOME=C:\Program Files\Java\jdk1.8.0_361
set PATH=%JAVA_HOME%\bin;%PATH%

echo Java configurado temporalmente:
java -version

echo.
echo Construyendo APK...
cd android

:: Limpiar build anterior
if exist build rmdir /s /q build
if exist app\build rmdir /s /q app\build

:: Construir APK de debug (más compatible)
echo Construyendo APK de debug...
call gradlew.bat assembleDebug

:: Verificar si se construyó exitosamente
if exist app\build\outputs\apk\debug\app-debug.apk (
    echo.
    echo ========================================
    echo APK construida exitosamente!
    echo ========================================
    echo Ubicación: android\app\build\outputs\apk\debug\app-debug.apk
    echo.
    echo Para instalar en tu dispositivo Android:
    echo 1. Habilita "Opciones de desarrollador" en tu Android
    echo 2. Habilita "Depuración USB"
    echo 3. Conecta tu dispositivo por USB
    echo 4. Ejecuta: adb install android\app\build\outputs\apk\debug\app-debug.apk
    echo.
) else (
    echo.
    echo ERROR: No se pudo construir el APK
    echo Intentando construir APK de release...
    call gradlew.bat assembleRelease
)

echo.
echo Proceso completado.
pause