@echo off
echo Solución para construir APK con Java compatible...

:: Verificar si existe Java 8 o 11 en el sistema
echo Buscando Java compatible...

:: Buscar Java 8
if exist "C:\Program Files\Java\jdk1.8.0_*" (
    echo Java 8 encontrado!
    for /d %%i in ("C:\Program Files\Java\jdk1.8.0_*") do set JAVA_HOME=%%i
    goto :build
)

:: Buscar Java 11
if exist "C:\Program Files\Java\jdk-11.*" (
    echo Java 11 encontrado!
    for /d %%i in ("C:\Program Files\Java\jdk-11.*") do set JAVA_HOME=%%i
    goto :build
)

:: Buscar Java 17
if exist "C:\Program Files\Java\jdk-17.*" (
    echo Java 17 encontrado!
    for /d %%i in ("C:\Program Files\Java\jdk-17.*") do set JAVA_HOME=%%i
    goto :build
)

:: Si no se encuentra, usar Java actual pero con configuración especial
echo Usando configuración especial para Java actual...
set JAVA_HOME=C:\Program Files\Java\jdk-25.0.1

:build
echo JAVA_HOME configurado: %JAVA_HOME%
echo.

:: Configurar PATH temporalmente
set PATH=%JAVA_HOME%\bin;%PATH%

echo Verificando versión de Java:
java -version
echo.

echo Construyendo APK...
cd android

:: Intentar construir APK de debug primero (más compatible)
echo Construyendo APK de debug...
call gradlew.bat assembleDebug --stacktrace

:: Verificar si se construyó exitosamente
if exist app\build\outputs\apk\debug\app-debug.apk (
    echo.
    echo ========================================
    echo APK construida exitosamente!
    echo ========================================
    echo Ubicación: android\app\build\outputs\apk\debug\app-debug.apk
    echo.
    echo Instrucciones para instalar:
    echo 1. Habilita "Opciones de desarrollador" en tu Android
    echo 2. Habilita "Depuración USB"
    echo 3. Conecta tu dispositivo por USB
    echo 4. Ejecuta: adb install android\app\build\outputs\apk\debug\app-debug.apk
    echo.
    echo O puedes copiar el APK manualmente a tu dispositivo e instalarlo.
    echo.
) else (
    echo ERROR: No se pudo construir el APK de debug.
    echo Intentando construir APK de release...
    call gradlew.bat assembleRelease --stacktrace
    
    if exist app\build\outputs\apk\release\app-release.apk (
        echo APK de release construida exitosamente!
        echo Ubicación: android\app\build\outputs\apk\release\app-release.apk
    ) else (
        echo ERROR: No se pudo construir ningún APK.
        echo.
        echo SOLUCIÓN ALTERNATIVA:
        echo 1. Descarga e instala Java 11 desde: https://adoptium.net/temurin/releases/?version=11
        echo 2. Reinicia tu computadora
        echo 3. Ejecuta este script nuevamente
        echo.
    )
)

echo.
echo Proceso completado.
pause