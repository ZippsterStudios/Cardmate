$ErrorActionPreference = 'Stop'

flutter build apk --debug

$outputDir = 'CODEDECK_BUILDS'
$artifact = Join-Path $outputDir 'Cardmate-debug.apk'

New-Item -ItemType Directory -Force -Path $outputDir | Out-Null
Copy-Item 'build/app/outputs/flutter-apk/app-debug.apk' $artifact -Force
Set-Content -Path 'CODEDECK_PHONE_ARTIFACT.txt' -Value $artifact
