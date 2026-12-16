# Second Story

**Gaya Baru, Cerita Kedua.**

Second Story adalah aplikasi mobile penjualan baju bekas (thrift) berbasis Flutter. Aplikasi ini membantu pembeli menjelajahi katalog baju bekas layak pakai, memilih ukuran, memasukkannya ke keranjang, dan memesan langsung dari HP, sehingga penjual kecil tidak perlu lagi mencatat pesanan secara manual lewat chat.

## Identitas

| | |
|---|---|
| Nama | Aulia Bathul Islamiyah |
| NIM | 701240076 |
| Kelas | SI 5C, Sistem Informasi |
| Mata kuliah | Pemrograman Mobile (SIF65005) |
| Dosen | Ahmad Nasukha, S.Hum., M.S.I |
| Kampus | UIN Sulthan Thaha Saifuddin Jambi |

## Masalah yang diselesaikan

Penjualan baju bekas sering dilakukan lewat media sosial dan chat, sehingga katalog tersebar, stok sulit dipantau, dan pesanan mudah terlewat. Second Story menyatukan katalog, keranjang, dan riwayat pesanan dalam satu aplikasi.

## Fitur

- Registrasi, login, dan logout dengan Firebase Authentication (sesi otomatis lewat `authStateChanges()`).
- Katalog baju dari REST API (JSON), lengkap dengan pencarian dan filter kategori.
- Penanganan empat keadaan tampilan: memuat, berhasil, kosong, dan galat dengan tombol **Coba Lagi**.
- Halaman detail baju: foto, kategori, ukuran, stok, harga, dan deskripsi.
- Keranjang belanja dengan Provider: tambah, ubah jumlah, hapus, total otomatis, dan badge jumlah item.
- Form checkout dengan validasi (nama, nomor HP, alamat, metode pembayaran).
- Riwayat transaksi tersimpan permanen di SQLite, dengan aksi tandai selesai dan hapus (dengan dialog konfirmasi).

## Screenshot

| Login | Registrasi | Katalog |
|---|---|---|
| ![Login](screenshots/01_login.jpeg) | ![Registrasi](screenshots/02_registrasi.jpeg) | ![Katalog](screenshots/03_katalog.jpeg) |

| Detail | Keranjang | Checkout |
|---|---|---|
| ![Detail](screenshots/04_detail.jpeg) | ![Keranjang](screenshots/05_keranjang.jpeg) | ![Checkout](screenshots/06_checkout.jpeg) |

| Riwayat transaksi | Validasi form | Pencarian tanpa hasil |
|---|---|---|
| ![Riwayat](screenshots/08_riwayat.jpeg) | ![Validasi](screenshots/07_validasi_form.jpeg) | ![Kosong](screenshots/09_katalog_kosong.jpeg) |

| Galat dan tombol Coba Lagi | Setelah registrasi |
|---|---|
| ![Error](screenshots/10_error_coba_lagi.jpeg) | ![Setelah daftar](screenshots/11_setelah_daftar.jpeg) |

Hasil `flutter analyze`:

![flutter analyze](screenshots/12_flutter_analyze.jpeg)

## Teknologi

- Flutter 3.50.1 (Dart 3, Material 3)
- Paket pub.dev: `material_ui`, `firebase_core`, `firebase_auth`, `provider`, `http`, `sqflite`, `path`, `flutter_launcher_icons` (dev)
- Backend dan data: Firebase Authentication, REST API (berkas `api/products.json` di repositori ini), SQLite
- Struktur folder `lib/`: `models/`, `services/`, `providers/`, `screens/`, `widgets/`

## Cara menjalankan

1. Pasang Flutter dan Android SDK, lalu pastikan `flutter doctor` bersih untuk Android.
2. Unduh repositori ini, lalu jalankan `flutter pub get`.
3. Hubungkan ke proyek Firebase milik Anda dengan `flutterfire configure` (aktifkan Authentication > Email/Password). Langkah ini membuat `lib/firebase_options.dart`.
4. Pastikan alamat katalog pada `lib/services/services.dart` mengarah ke berkas `api/products.json` di repositori Anda.
5. Hubungkan HP Android (USB debugging aktif), lalu jalankan `flutter run`.
6. Untuk membuat APK: `flutter build apk --release`.

## Unduh dan tonton

- APK release: https://github.com/auliabatul1-dot/uas-mobile-701240076-secondstory/releases/tag/v1.0.0 (github)
                https://drive.google.com/drive/folders/1ahwupTqNYUrbgHf2hDIJO2WUyksEd3fg?usp=drive_link (google drive)
- Video penjelasan: [ISI TAUTAN VIDEO]

## Akun uji

Daftar akun baru lewat tombol **Daftar** di halaman login, atau gunakan akun uji berikut:

- Email: `admin@gmail.com`
- Kata sandi: `123456`

## Sumber aset dan pemakaian AI

- Logo dibuat oleh pemilik proyek. Ilustrasi baju pada katalog dibuat sebagai gambar contoh dan dapat diganti dengan foto barang asli.
- Paket dan dokumentasi: dokumentasi resmi Flutter (docs.flutter.dev), Firebase (firebase.google.com/docs), dan paket di pub.dev yang disebutkan di atas.
- Alat bantu AI (Claude) dipakai untuk membantu menulis sebagian kode awal dan belajar alurnya. Rincian bagian yang dibantu AI dan yang saya ubah sendiri tercantum pada lampiran laporan.
