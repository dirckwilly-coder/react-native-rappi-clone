@echo off
echo ============================================
echo Moviendo proyecto React Native a D:
echo ============================================
echo.

:: Crear directorio principal en D:
echo Creando estructura en D:\ReactNativeProjects\app...
mkdir "D:\ReactNativeProjects\app" 2>nul
mkdir "D:\ReactNativeProjects\app\android" 2>nul
mkdir "D:\ReactNativeProjects\app\android\app" 2>nul
mkdir "D:\ReactNativeProjects\app\android\gradle\wrapper" 2>nul
mkdir "D:\ReactNativeProjects\app\src" 2>nul
mkdir "D:\ReactNativeProjects\app\node_modules" 2>nul

echo.
echo Copiando archivos principales...
echo.

:: Copiar archivos principales del proyecto
echo 1. Copiando archivos de configuración...
copy "package.json" "D:\ReactNativeProjects\app\" >nul
copy "package-lock.json" "D:\ReactNativeProjects\app\" >nul 2>&1
copy "yarn.lock" "D:\ReactNativeProjects\app\" >nul 2>&1
copy "App.js" "D:\ReactNativeProjects\app\" >nul
copy "index.js" "D:\ReactNativeProjects\app\" >nul
copy "metro.config.js" "D:\ReactNativeProjects\app\" >nul 2>&1
copy "babel.config.js" "D:\ReactNativeProjects\app\" >nul 2>&1

echo 2. Copiando directorio src...
xcopy /E /I /Y "src" "D:\ReactNativeProjects\app\src\" >nul

echo 3. Copiando directorio android...
xcopy /E /I /Y "android" "D:\ReactNativeProjects\app\android\" >nul

echo 4. Copiando node_modules (esto puede tardar)...
xcopy /E /I /Y "node_modules" "D:\ReactNativeProjects\app\node_modules\" >nul

echo.
echo ============================================
echo Proyecto movido exitosamente!
echo ============================================
echo.
echo Ubicación nueva: D:\ReactNativeProjects\app
echo.
echo Ahora puedes:
echo 1. Abrir una terminal nueva
echo 2. Navegar a: D:\ReactNativeProjects\app
echo 3. Ejecutar: cd android ^&^& gradlew.bat assembleDebug
echo.
pause