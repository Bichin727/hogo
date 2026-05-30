# Start Hugo dev server with project-local Dart Sass on PATH (before npm's incompatible "sass").
$ErrorActionPreference = "Stop"
$Root = Split-Path $PSScriptRoot -Parent
$SassDir = Join-Path $Root "tools\dart-sass\dart-sass"
$SassBat = Join-Path $SassDir "sass.bat"

if (-not (Test-Path $SassBat)) {
    & (Join-Path $PSScriptRoot "setup-dart-sass.ps1")
}

$env:PATH = "$SassDir;$env:PATH"

Set-Location $Root
if ($args.Count -gt 0) {
    hugo @args
} else {
    hugo server
}
