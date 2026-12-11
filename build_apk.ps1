function Run($cmd) {
  Write-Host "> $cmd" -ForegroundColor Cyan
  Invoke-Expression $cmd
  if ($LASTEXITCODE -ne 0) { Write-Host "GAGAL di: $cmd" -ForegroundColor Red; exit 1 }
}
Set-Location $PSScriptRoot
foreach ($t in "flutter","dart","npm") {
  if (-not (Get-Command $t -ErrorAction SilentlyContinue)) { Write-Host "$t belum terpasang" -ForegroundColor Red; exit 1 }
}
Run "flutter create --org id.ac.uinjambi.si5c --project-name thrift_aulia --platforms android ."
Run "flutter pub add firebase_core firebase_auth provider http sqflite path"
Run "flutter pub add dev:flutter_launcher_icons"
Run "dart run flutter_launcher_icons"

$m = "$PSScriptRoot\android\app\src\main\AndroidManifest.xml"
$x = Get-Content $m -Raw
if ($x -notmatch "android.permission.INTERNET") {
  $x = $x -replace "<application", "<uses-permission android:name=`"android.permission.INTERNET`"/>`r`n    <application"
}
$x = $x -replace 'android:label="[^"]*"', 'android:label="Thrift Aulia"'
[IO.File]::WriteAllText($m, $x)

if (-not (Test-Path "lib\firebase_options.dart")) {
  if (-not (Get-Command firebase -ErrorAction SilentlyContinue)) { Run "npm install -g firebase-tools" }
  Run "firebase login"
  Run "dart pub global activate flutterfire_cli"
  Run "dart pub global run flutterfire_cli:flutterfire configure --platforms=android"
}

$url = Read-Host "URL raw products.json (Enter jika sudah diisi / nanti saja)"
if ($url) {
  $s = "$PSScriptRoot\lib\services\services.dart"
  $c = (Get-Content $s -Raw) -replace "'https://[^']*products\.json'", "'$url'"
  [IO.File]::WriteAllText($s, $c)
}

Run "flutter test"
Run "flutter build apk --release"
Copy-Item "build\app\outputs\flutter-apk\app-release.apk" "ThriftAulia_701240076_v1.0.0.apk" -Force
Write-Host "SELESAI: ThriftAulia_701240076_v1.0.0.apk" -ForegroundColor Green
