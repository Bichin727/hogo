# Downloads standalone Dart Sass (required by Hugo; npm "sass" does not support --embedded).
$ErrorActionPreference = "Stop"
$Version = "1.100.0"
$Root = Split-Path $PSScriptRoot -Parent
$InstallDir = Join-Path $Root "tools\dart-sass"
$SassBat = Join-Path $InstallDir "dart-sass\sass.bat"

if (Test-Path $SassBat) {
    Write-Host "Dart Sass already installed at $SassBat"
    & $SassBat --embedded --version | Out-Null
    exit 0
}

New-Item -ItemType Directory -Force -Path $InstallDir | Out-Null
$zip = Join-Path $env:TEMP "dart-sass-$Version-windows-x64.zip"
$url = "https://github.com/sass/dart-sass/releases/download/$Version/dart-sass-$Version-windows-x64.zip"

Write-Host "Downloading Dart Sass $Version..."
Invoke-WebRequest -Uri $url -OutFile $zip -UseBasicParsing
Expand-Archive -Path $zip -DestinationPath $InstallDir -Force
Remove-Item $zip -ErrorAction SilentlyContinue

if (-not (Test-Path $SassBat)) {
    throw "Install failed: $SassBat not found"
}

Write-Host "Installed Dart Sass to $SassBat"
& $SassBat --embedded --version
