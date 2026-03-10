@echo off
echo Instalando Java 17 para React Native...

:: Crear directorio temporal
mkdir "%TEMP%\java17" 2>nul

:: Descargar Java 17 desde Adoptium
echo Descargando Java 17...
powershell -Command "Invoke-WebRequest -Uri 'https://github.com/adoptium/temurin17-binaries/releases/download/jdk-17.0.13%2B11/OpenJDK17U-jdk_x64_windows_hotspot_17.0.13_11.zip' -OutFile '%TEMP%\java17\jdk17.zip'"

:: Extraer Java 17
echo Extrayendo Java 17...
powershell -Command "Expand-Archive -Path '%TEMP%\java17\jdk17.zip' -DestinationPath 'C:\Java17' -Force"

:: Configurar variables de entorno
echo Configurando variables de entorno...
setx JAVA_HOME "C:\Java17\jdk-17.0.13+11" /M
setx PATH "%PATH%;C:\Java17\jdk-17.0.13+11\bin" /M

echo Java 17 instalado exitosamente!
echo JAVA_HOME: C:\Java17\jdk-17.0.13+11
echo.
echo Por favor, reinicia el terminal y ejecuta:
echo cd android
echo gradlew.bat assembleRelease
echo.
pause