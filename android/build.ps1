param(
    [Parameter(Mandatory=$true)][string]$SdkRoot,
    [Parameter(Mandatory=$true)][string]$JdkRoot,
    [Parameter(Mandatory=$true)][string]$BuildDir
)
$ErrorActionPreference = 'Stop'
$env:JAVA_HOME = (Resolve-Path -LiteralPath $JdkRoot).Path
$sdk = (Resolve-Path -LiteralPath $SdkRoot).Path
$build = (New-Item -ItemType Directory -Force $BuildDir).FullName
$classes = (New-Item -ItemType Directory -Force "$build/classes").FullName
$dex = (New-Item -ItemType Directory -Force "$build/dex").FullName
$platform = "$sdk/platforms/android-35/android.jar"
$tools = "$sdk/build-tools/35.0.0"
$key = "$build/dayplanner-test.jks"
$entry = 'com/dayplanner/student/MainActivity.class'

function Invoke-Tool([string]$Tool, [string[]]$Arguments) {
    & $Tool @Arguments
    if ($LASTEXITCODE -ne 0) { throw "$Tool failed with exit $LASTEXITCODE" }
}

Invoke-Tool "$env:JAVA_HOME/bin/javac.exe" @('-encoding','UTF-8','--release','8','-classpath',$platform,'-d',$classes,"$PSScriptRoot/src/com/dayplanner/student/MainActivity.java")
Invoke-Tool "$tools/d8.bat" @('--min-api','26','--lib',$platform,'--output',$dex,"$classes/$entry")
Invoke-Tool "$tools/aapt2.exe" @('compile','--dir',"$PSScriptRoot/res",'-o',"$build/resources.zip")
Invoke-Tool "$tools/aapt2.exe" @('link','--manifest',"$PSScriptRoot/AndroidManifest.xml",'-I',$platform,'-A',"$PSScriptRoot/../demo",'-o',"$build/unsigned.apk",'--auto-add-overlay',"$build/resources.zip")
Invoke-Tool "$env:JAVA_HOME/bin/jar.exe" @('uf',"$build/unsigned.apk",'-C',$dex,'classes.dex')
Invoke-Tool "$tools/zipalign.exe" @('-f','4',"$build/unsigned.apk","$build/aligned.apk")
if (-not (Test-Path -LiteralPath $key)) {
    Invoke-Tool "$env:JAVA_HOME/bin/keytool.exe" @('-genkeypair','-keystore',$key,'-alias','dayplanner-test',
        '-storepass','android','-keypass','android','-keyalg','RSA','-keysize','2048','-validity','3650','-dname','CN=Day Planner Test')
}
Invoke-Tool "$tools/apksigner.bat" @('sign','--ks',$key,'--ks-key-alias','dayplanner-test','--ks-pass','pass:android',
    '--key-pass','pass:android','--out',"$build/DayPlanner.apk","$build/aligned.apk")
Invoke-Tool "$tools/apksigner.bat" @('verify','--verbose',"$build/DayPlanner.apk")
Invoke-Tool "$tools/aapt2.exe" @('dump','badging',"$build/DayPlanner.apk")
