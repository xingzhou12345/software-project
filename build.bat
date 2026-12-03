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
call "%~dp0gradlew.bat" build --offline --console=plain
if errorlevel 1 pause
