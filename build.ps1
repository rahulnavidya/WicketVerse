$ErrorActionPreference = 'Stop'
$ProjectRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $ProjectRoot

# Android Studio's default Windows SDK location is detected automatically.
if (-not $env:ANDROID_HOME -and -not $env:ANDROID_SDK_ROOT) {
    $DefaultSdk = Join-Path $env:LOCALAPPDATA 'Android\Sdk'
    if (Test-Path (Join-Path $DefaultSdk 'platforms\android-36\android.jar')) {
        $env:ANDROID_HOME = $DefaultSdk
        $env:ANDROID_SDK_ROOT = $DefaultSdk
    }
}

$Sdk = if ($env:ANDROID_HOME) { $env:ANDROID_HOME } else { $env:ANDROID_SDK_ROOT }
if (-not $Sdk -or -not (Test-Path (Join-Path $Sdk 'platforms\android-36\android.jar'))) {
    throw 'Android SDK Platform 36 was not found. Install it from Android Studio > SDK Manager, then set ANDROID_HOME or ANDROID_SDK_ROOT.'
}

Write-Host "Android SDK: $Sdk" -ForegroundColor DarkGray
Write-Host 'Running WicketVerse unit tests and assembling the debug APK...' -ForegroundColor Cyan
& "$ProjectRoot\gradlew.bat" :app:testDebugUnitTest :app:assembleDebug
if ($LASTEXITCODE -ne 0) { throw "Gradle build failed with exit code $LASTEXITCODE" }

$Apk = Join-Path $ProjectRoot 'app\build\outputs\apk\debug\app-debug.apk'
if (-not (Test-Path $Apk)) { throw "Build completed but APK was not found at $Apk" }
Write-Host "APK created: $Apk" -ForegroundColor Green
