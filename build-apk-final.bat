@echo off
echo Construyendo APK para React Native 0.61.5...
echo.

:: Configurar variables de entorno
echo Configurando entorno...
set JAVA_HOME=C:\Program Files\Java\jdk-25.0.1
set PATH=%JAVA_HOME%\bin;%PATH%

echo JAVA_HOME: %JAVA_HOME%
echo.

:: Verificar Java
echo Versión de Java:
java -version
echo.

:: Navegar al directorio Android
cd android

:: Limpiar build anterior
echo Limpiando build anterior...
if exist app\build rmdir /s /q app\build
if exist build rmdir /s /q build

:: Intentar construir con configuración especial
echo Construyendo APK de debug...
call gradlew.bat assembleDebug --no-daemon --stacktrace --warning-mode all

:: Verificar resultado
if exist app\build\outputs\apk\debug\app-debug.apk (
    echo.
    echo ========================================
    echo ¡APK construida exitosamente!
    echo ========================================
    echo.
    echo Ubicación del APK:
    echo %cd%\app\build\outputs\apk\debug\app-debug.apk
    echo.
    echo Para instalar en tu dispositivo Android:
    echo 1. Habilita "Opciones de desarrollador" en tu Android
    echo 2. Habilita "Depuración USB"
    echo 3. Conecta tu dispositivo por USB
    echo 4. Ejecuta: adb install app\build\outputs\apk\debug\app-debug.apk
    echo.
    echo O puedes copiar el archivo APK manualmente a tu dispositivo.
    echo.
) else (
    echo.
    echo ERROR: No se pudo construir el APK.
    echo.
    echo SOLUCIÓN ALTERNATIVA:
    echo 1. Descarga e instala Android Studio desde: https://developer.android.com/studio
    echo 2. Abre el proyecto en: %cd%
    echo 3. Usa el menú Build -^> Build Bundle(s) / APK(s) -^> Build APK(s)
    echo.
)

echo Proceso completado.
pause