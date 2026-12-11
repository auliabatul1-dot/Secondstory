# Thrift Aulia
Aplikasi penjualan baju bekas. Aulia Bathul Islamiyah, 701240076, SI 5C.

Fitur: login/registrasi Firebase, katalog REST API (cari, filter), detail, keranjang Provider, checkout tervalidasi, riwayat SQLite.

## Cara cepat (Windows)
Terminal VS Code: `powershell -ExecutionPolicy Bypass -File .\build_apk.ps1`

## Cara manual
1. `flutter create --org id.ac.uinjambi.si5c --project-name thrift_aulia --platforms android .`
2. `flutter pub add firebase_core firebase_auth provider http sqflite path`
3. `flutter pub add dev:flutter_launcher_icons`
4. `dart run flutter_launcher_icons`
5. Firebase: buat proyek di console.firebase.google.com, aktifkan Authentication > Email/Password. Lalu `npm i -g firebase-tools`, `firebase login`, `dart pub global activate flutterfire_cli`, `flutterfire configure` (menghasilkan lib/firebase_options.dart).
6. Di android/app/src/main/AndroidManifest.xml, tambahkan di atas `<application`:
   `<uses-permission android:name="android.permission.INTERNET"/>`
   dan ubah android:label menjadi "Thrift Aulia".
7. Upload proyek ke GitHub (publik), ganti URL di lib/services/services.dart dengan URL raw api/products.json.
8. `flutter analyze`, `flutter test`, lalu `flutter build apk --release`.

Hasil: build/app/outputs/flutter-apk/app-release.apk

## Sumber
Paket pub.dev di atas; gambar contoh dari picsum.photos (ganti dengan foto barang asli).

## Pemakaian AI
Kode awal dibantu Claude. (Catat prompt dan bagian yang Anda ubah sendiri.)
