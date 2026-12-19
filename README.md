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

Penjualan baju bekas sering dilakukan lewat media sosial dan chat, sehingga katalog tersebar, stok sulit dipantau, dan pesanan mudah terlewat. Second Story menyatukan katalog, keranjang, dan riwayat pesanan dalam satu aplikasi, serta memberi penjual panel admin untuk mengelola pesanan dan produk.

## Fitur

**Pelanggan**

- Registrasi, login, dan logout dengan Firebase Authentication (sesi otomatis lewat `authStateChanges()`).
- Katalog baju dari REST API (JSON), lengkap dengan pencarian dan filter kategori.
- Penanganan empat keadaan tampilan: memuat, berhasil, kosong, dan galat dengan tombol **Coba Lagi**.
- Halaman detail baju: foto, kategori, ukuran, stok, harga, dan deskripsi.
- Keranjang belanja dengan Provider: tambah, ubah jumlah, hapus, total otomatis, dan badge jumlah item.
- Form checkout dengan validasi (nama, nomor HP, alamat, metode pembayaran).
- Riwayat transaksi tersimpan permanen di SQLite, dengan aksi tandai selesai dan hapus (dengan dialog konfirmasi).

**Admin**

- Panel admin khusus akun admin: ringkasan jumlah pesanan, pesanan yang belum selesai, dan pendapatan.
- Kelola pesanan: ubah status (Diproses, Dikirim, Selesai, Dibatalkan) dan hapus pesanan dengan dialog konfirmasi.
- Tambah produk baru (nama, kategori, ukuran, harga, stok, deskripsi) dengan foto yang dipilih dari galeri perangkat, disimpan permanen di SQLite.
- Kelola Produk: daftar produk buatan admin dan hapus produk dengan dialog konfirmasi.

## Screenshot

**Pelanggan**

| Login | Registrasi | Katalog |
|---|---|---|
| ![Login](screenshots/01_login.jpeg) | ![Registrasi](screenshots/02_registrasi.jpeg) | ![Katalog](screenshots/03_katalog.jpeg) |

| Detail | Keranjang | Checkout |
|---|---|---|
| ![Detail](screenshots/04_detail.jpeg) | ![Keranjang](screenshots/05_keranjang.jpeg) | ![Checkout](screenshots/06_checkout.jpeg) |

| Riwayat transaksi | Validasi form | Pencarian tanpa hasil |
|---|---|---|
| ![Riwayat](screenshots/08_riwayat.jpeg) | ![Validasi](screenshots/07_validasi_form.jpeg) | ![Kosong](screenshots/09_katalog_kosong.jpeg) |

| Galat dan tombol Coba Lagi | Setelah registrasi | Katalog dengan produk baru |
|---|---|---|
| ![Error](screenshots/10_error_coba_lagi.jpeg) | ![Setelah daftar](screenshots/11_setelah_daftar.jpeg) | ![Katalog produk baru](screenshots/16_katalog_produk_baru.jpeg) |

**Admin**

| Panel admin | Tambah produk | Kelola produk |
|---|---|---|
| ![Panel admin](screenshots/13_panel_admin.jpeg) | ![Tambah produk](screenshots/14_tambah_produk.jpeg) | ![Kelola produk](screenshots/15_kelola_produk.jpeg) |

Hasil `flutter analyze`:

![flutter analyze](screenshots/12_flutter_analyze.jpeg)

## Teknologi

- Flutter 3.50.1 (Dart 3, Material 3)
- Paket pub.dev: `material_ui`, `firebase_core`, `firebase_auth`, `provider`, `http`, `sqflite`, `sqflite_common_ffi_web`, `path`, `path_provider`, `image_picker`, `flutter_launcher_icons` (dev)
- Backend dan data: Firebase Authentication, REST API (berkas `api/products.json` di repositori ini), SQLite
- Struktur folder `lib/`: `models/`, `services/`, `providers/`, `screens/`, `widgets/`, `utils/`

## Cara menjalankan

1. Pasang Flutter dan Android SDK, lalu pastikan `flutter doctor` bersih untuk Android.
2. Unduh repositori ini, lalu jalankan `flutter pub get`.
3. Hubungkan ke proyek Firebase milik Anda dengan `flutterfire configure` (aktifkan Authentication > Email/Password). Langkah ini membuat `lib/firebase_options.dart`.
4. Pastikan alamat katalog pada `lib/services/services.dart` mengarah ke berkas `api/products.json` di repositori Anda.
5. Hubungkan HP Android (USB debugging aktif), lalu jalankan `flutter run`. Izinkan akses galeri jika diminta saat memilih foto produk.
6. Untuk membuat APK: `flutter build apk --release`.

## Unduh dan tonton

- APK release (GitHub): https://github.com/auliabatul1-dot/uas-mobile-701240076-secondstory/releases/tag/v1.1.0
- APK release (Google Drive): https://drive.google.com/drive/folders/1ahwupTqNYUrbgHf2hDIJO2WUyksEd3fg?usp=drive_link
- Video penjelasan: [ISI TAUTAN VIDEO]

## Catatan dan batasan

- Produk bawaan berasal dari `api/products.json`; untuk mengubahnya, edit berkas itu di repositori. Produk yang ditambah admin tersimpan di SQLite pada perangkat tersebut, sehingga tidak muncul di perangkat lain.
- Foto dari galeri disimpan di folder aplikasi (HP) atau sebagai teks base64 (web). Foto belum diunggah ke server.
- Hanya produk buatan admin yang dapat dihapus dari aplikasi.

## Akun uji

| Peran | Email | Kata sandi | Tampilan setelah login |
|---|---|---|---|
| Pelanggan | `pelanggan@gmail.com` | `123456` | Katalog, keranjang, checkout, riwayat |
| Admin | `admin@gmail.com` | `123456` | Panel Admin (pesanan dan produk) |

Pelanggan baru juga bisa mendaftar sendiri lewat tombol **Daftar** di halaman login.

## Sumber aset dan pemakaian AI

- Logo dibuat oleh pemilik proyek. Ilustrasi baju pada katalog dibuat sebagai gambar contoh dan dapat diganti dengan foto barang asli.
- Paket dan dokumentasi: dokumentasi resmi Flutter (docs.flutter.dev), Firebase (firebase.google.com/docs), dan paket di pub.dev yang disebutkan di atas.
- Alat bantu AI (Claude) dipakai untuk membantu menulis sebagian kode awal dan belajar alurnya. Fitur pilih foto dari galeri dan Kelola Produk (hapus produk oleh admin) juga dibuat dengan bantuan AI, lalu saya uji dan sesuaikan sendiri pada proyek ini. Rincian bagian yang dibantu AI dan yang saya ubah sendiri tercantum pada lampiran laporan.