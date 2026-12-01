@echo off
setlocal
set "GRADLE_VERSION=8.13"
set "GRADLE_HOME=%USERPROFILE%\.gradle\wicketverse\gradle-%GRADLE_VERSION%"
set "GRADLE_ZIP=%USERPROFILE%\.gradle\wicketverse\gradle-%GRADLE_VERSION%-bin.zip"
if not exist "%GRADLE_HOME%\bin\gradle.bat" (
  if not exist "%USERPROFILE%\.gradle\wicketverse" mkdir "%USERPROFILE%\.gradle\wicketverse"
  echo WicketVerse needs Gradle %GRADLE_VERSION%. Downloading the pinned Gradle distribution...
  powershell -NoProfile -ExecutionPolicy Bypass -Command "$ErrorActionPreference='Stop'; Invoke-WebRequest -Uri 'https://services.gradle.org/distributions/gradle-%GRADLE_VERSION%-bin.zip' -OutFile '%GRADLE_ZIP%'; Expand-Archive -LiteralPath '%GRADLE_ZIP%' -DestinationPath '%USERPROFILE%\.gradle\wicketverse' -Force"
  if errorlevel 1 exit /b 1
)
call "%GRADLE_HOME%\bin\gradle.bat" %*
exit /b %ERRORLEVEL%
