@echo off
setlocal
cd /d "%~dp0"
if not defined JAVA_HOME if exist "D:\bin\java.exe" (
    if not exist "%TEMP%\campus-jdk\bin\java.exe" mklink /J "%TEMP%\campus-jdk" "D:\" >nul 2>&1
    if exist "%TEMP%\campus-jdk\bin\java.exe" set "JAVA_HOME=%TEMP%\campus-jdk"
)
if "%JAVA_HOME%"=="D:\" (
    if not exist "%TEMP%\campus-jdk\bin\java.exe" mklink /J "%TEMP%\campus-jdk" "D:\" >nul 2>&1
    if exist "%TEMP%\campus-jdk\bin\java.exe" set "JAVA_HOME=%TEMP%\campus-jdk"
)
set "GRADLE_USER_HOME=%~dp0.gradle-home"
set "OFFLINE_FLAG="
if exist "%~dp0.gradle-home\caches\modules-2" set "OFFLINE_FLAG=--offline"
echo ============================================================
echo  SWJTU Campus Club Activity App
echo  Open in browser: http://localhost:8080
echo  Keep this window open while using the app.
echo ============================================================
call "%~dp0gradlew.bat" run %OFFLINE_FLAG% --console=plain
if errorlevel 1 (
    echo.
    echo [ERROR] Failed to start. Check the log above.
    pause
)
