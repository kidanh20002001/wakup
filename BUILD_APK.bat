@echo off
setlocal
cd /d "%~dp0"
if not defined ANDROID_HOME if exist "%LOCALAPPDATA%\Android\Sdk" set "ANDROID_HOME=%LOCALAPPDATA%\Android\Sdk"
if not defined ANDROID_HOME (echo Android SDK not found. Install Android Studio and SDK 35.& pause & exit /b 1)
if not exist "%ANDROID_HOME%\platforms\android-35\android.jar" (echo Install Android SDK Platform 35 first.& pause & exit /b 1)
if not defined JAVA_HOME if exist "%ProgramFiles%\Android\Android Studio\jbr\bin\java.exe" set "JAVA_HOME=%ProgramFiles%\Android\Android Studio\jbr"
if not exist "%~dp0.gradle-dist\gradle-8.9\bin\gradle.bat" (
 powershell -NoProfile -Command "$ErrorActionPreference='Stop'; New-Item -ItemType Directory -Force '.gradle-dist' | Out-Null; Invoke-WebRequest 'https://services.gradle.org/distributions/gradle-8.9-bin.zip' -OutFile '.gradle-dist\gradle.zip'; Expand-Archive '.gradle-dist\gradle.zip' '.gradle-dist' -Force"
 if errorlevel 1 (pause & exit /b 1)
)
call "%~dp0.gradle-dist\gradle-8.9\bin\gradle.bat" assembleDebug
if errorlevel 1 (echo Build failed.& pause & exit /b 1)
copy /Y "app\build\outputs\apk\debug\app-debug.apk" "TeleWake.apk"
echo APK: %~dp0TeleWake.apk
pause
