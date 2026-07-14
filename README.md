<h1 align="center">📋 ATTENDIFY</h1>

<h3 align="center">Perancangan Sistem Presensi Mahasiswa Berbasis QR Code dengan Flutter dan SQLite</h3>

[![Last Commit](https://img.shields.io/github/last-commit/arnatadecoco/Attendify_new)](https://github.com/arnatadecoco/Attendify_new/commits/main)
![Languages](https://img.shields.io/github/languages/count/arnatadecoco/Attendify_new)
![Repo Size](https://img.shields.io/github/repo-size/arnatadecoco/Attendify_new)

**Attendify** adalah aplikasi presensi mahasiswa berbasis *mobile* yang menggunakan **QR Code** sebagai identitas digital mahasiswa. Dosen dapat memindai QR Code mahasiswa untuk mencatat kehadiran secara otomatis dan *real-time*, atau melakukan pencatatan manual jika diperlukan. Aplikasi ini dikembangkan menggunakan **Flutter** dan **Dart**, dengan basis data lokal **SQLite**.

<p align="left">
  <img src="https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white" />
  <img src="https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white" />
  <img src="https://img.shields.io/badge/SQLite-003B57?style=for-the-badge&logo=sqlite&logoColor=white" />
  <img src="https://img.shields.io/badge/Android_Studio-3DDC84?style=for-the-badge&logo=androidstudio&logoColor=white" />
  <img src="https://img.shields.io/badge/VS_Code-007ACC?style=for-the-badge&logo=visualstudiocode&logoColor=white" />
</p>

---

## 📖 Daftar Isi
- [Overview](#-overview)
- [Latar Belakang](#-latar-belakang)
- [Fitur Utama](#-fitur-utama)
- [Aktor Sistem](#-aktor-sistem)
- [Teknologi yang Digunakan](#️-teknologi-yang-digunakan)
- [Prasyarat](#-prasyarat)
- [Instalasi](#-instalasi)
- [Struktur Basis Data](#️-struktur-basis-data)
- [Cara Kerja Sistem](#-cara-kerja-sistem)
- [Panduan Penggunaan](#-panduan-penggunaan)
- [Pengujian](#-pengujian)
- [Keunggulan Aplikasi](#-keunggulan-aplikasi)
- [Kontribusi](#-kontribusi)
- [Tim Pengembang](#-tim-pengembang)
- [Lisensi](#-lisensi)
- [Daftar Pustaka](#-daftar-pustaka)

---

## 🔎 Overview
Attendify dirancang untuk mengatasi kelemahan sistem presensi manual (tanda tangan kertas) yang rentan terhadap kesalahan pencatatan dan kecurangan seperti titip absen. Dengan memanfaatkan QR Code sebagai identitas unik mahasiswa, dosen dapat mencatat kehadiran mahasiswa secara cepat, akurat, dan terstruktur langsung melalui *smartphone*.

## 📚 Latar Belakang
Proses presensi manual di lingkungan kampus masih memiliki beberapa kendala, di antaranya:
- Data kehadiran kurang rapi dan berisiko salah catat
- Rawan kecurangan (mahasiswa dapat dititipkan absen)
- Dosen membutuhkan waktu tambahan untuk merekap kehadiran secara manual

Attendify hadir sebagai solusi berbasis *mobile* yang membuat proses presensi lebih praktis, cepat, dan dapat diakses kapan saja.

---

## ✨ Fitur Utama
- **Login Dosen** — Autentikasi menggunakan NIDN dan password
- **Kelola Data Program Studi (Prodi)** — Tambah, ubah, hapus data prodi
- **Kelola Mata Kuliah** — Tambah, ubah, hapus data mata kuliah per prodi
- **Kelola Data Mahasiswa** — Tambah, ubah, lihat, dan hapus data mahasiswa
- **Generate QR Code Mahasiswa** — Membuat QR Code unik otomatis berdasarkan data mahasiswa untuk kartu identitas digital
- **Scan QR Code Kehadiran** — Presensi otomatis melalui kamera *smartphone* dosen
- **Kehadiran Manual** — Alternatif pencatatan kehadiran tanpa QR Code (jika kartu tidak terbaca)
- **Kelola Data Kehadiran** — Melihat, mengubah, dan menghapus data kehadiran mahasiswa
- **Logout** — Mengakhiri sesi penggunaan aplikasi

---

## 👥 Aktor Sistem
Sistem Attendify melibatkan dua aktor utama:

| Aktor | Hak Akses |
|-------|-----------|
| **Dosen** | Login, kelola prodi, kelola mata kuliah, kelola data mahasiswa, generate QR Code, scan QR presensi, presensi manual, kelola data kehadiran, logout |
| **Mahasiswa** | Memiliki kartu identitas berisi QR Code dan menunjukkannya kepada dosen saat proses presensi |

---

## 🛠️ Teknologi yang Digunakan

**Perangkat Lunak (Software):**
| Kategori | Teknologi |
|----------|-----------|
| Framework | Flutter |
| Bahasa Pemrograman | Dart |
| Database | SQLite |
| IDE | Visual Studio Code |
| Emulator | Android Studio |
| Browser | Google Chrome / Microsoft Edge |
| Desain Diagram | Draw.io |
| Desain UI/UX | Figma |
| Sistem Operasi Pengembangan | Windows 10/11 |

**Perangkat Keras (Hardware) minimum:**
| Perangkat | Spesifikasi |
|-----------|-------------|
| Laptop/Komputer | Intel Core i5 / AMD Ryzen 5, RAM 8 GB, SSD 256 GB, Monitor 14 inch |
| Smartphone | Android, RAM min. 3 GB, koneksi internet |

---

## 📋 Prasyarat

Sebelum instalasi, pastikan sudah terpasang:

- [Flutter SDK](https://docs.flutter.dev/get-started/install)
- [Dart SDK](https://dart.dev/get-dart) (umumnya sudah termasuk dalam Flutter SDK)
- [Android Studio](https://developer.android.com/studio) (untuk emulator Android)
- [Visual Studio Code](https://code.visualstudio.com/) dengan ekstensi Flutter & Dart
- Perangkat Android fisik atau emulator untuk menjalankan aplikasi

Cek instalasi Flutter dengan:
```bash
flutter doctor
```

---

## 🚀 Instalasi

### 1. Clone Repository
```bash
git clone https://github.com/arnatadecoco/Attendify_new.git
cd Attendify_new
```

### 2. Install Dependencies
```bash
flutter pub get
```

### 3. Jalankan Aplikasi
```bash
# Cek daftar device/emulator yang tersedia
flutter devices

# Jalankan aplikasi pada device/emulator yang dipilih
flutter run
```

### 4. Build APK (opsional, untuk distribusi)
```bash
flutter build apk --release
```
File APK hasil build akan tersedia di `build/app/outputs/flutter-apk/app-release.apk`.

> 📝 *Jika struktur folder proyek berbeda (misalnya nama file utama bukan main.dart, atau ada konfigurasi tambahan), sesuaikan langkah di atas dengan kondisi proyek kamu.*

---

## 🗂️ Struktur Basis Data

Attendify menggunakan SQLite dengan struktur tabel sebagai berikut:

| Tabel | Fungsi | Primary Key | Foreign Key |
|-------|--------|--------------|--------------|
| **Users** | Menyimpan data mahasiswa | id | - |
| **Dosens** | Menyimpan data akun dosen untuk login | id | - |
| **Prodi** | Menyimpan data program studi | id | - |
| **Matkul** | Menyimpan data mata kuliah | id | prodi_id → Prodi(id) |
| **Prodi User** | Relasi mahasiswa dengan program studi | - | prodi_id → Prodi(id), user_id → Users(id) |
| **Attendance** | Menyimpan data kehadiran mahasiswa | id | matkul_id → Matkul(id), user_id → Users(id) |

**Relasi utama:**
- Satu **Prodi** memiliki banyak **Mata Kuliah** dan banyak **Mahasiswa**
- Satu **Mata Kuliah** memiliki banyak data **Attendance**
- Satu **Mahasiswa (Users)** memiliki banyak data **Attendance**

---

## ⚙️ Cara Kerja Sistem

1. **Login Dosen** — Dosen login menggunakan NIDN dan password
2. **Kelola Data** — Dosen mengelola data prodi, mata kuliah, dan mahasiswa
3. **Generate QR Code** — Sistem membuat QR Code unik berdasarkan data mahasiswa
4. **Presensi** — Mahasiswa menunjukkan QR Code, dosen memindainya melalui aplikasi
5. **Validasi & Pencatatan** — Sistem memvalidasi QR Code dan menyimpan waktu kehadiran ke database SQLite
6. **Presensi Manual** — Jika QR Code bermasalah, dosen dapat mencatat kehadiran secara manual dari daftar mahasiswa
7. **Laporan Kehadiran** — Dosen dapat melihat, mengubah, dan menghapus data kehadiran

---

## 🎮 Panduan Penggunaan

### Untuk Dosen
1. Buka aplikasi dan masuk ke halaman Login
2. Masukkan **NIDN** dan **password**, lalu tekan tombol Login
3. Setelah berhasil, dosen diarahkan ke halaman **Dashboard**
4. Kelola data **Prodi** dan **Mata Kuliah** melalui menu masing-masing
5. Tambahkan data **Mahasiswa**, lalu generate **QR Code** untuk masing-masing mahasiswa
6. Saat perkuliahan berlangsung, gunakan menu **Scan QR Kehadiran** untuk memindai kartu QR mahasiswa
7. Jika QR Code tidak dapat dipindai, gunakan menu **Kehadiran Manual**
8. Tekan **Logout** untuk mengakhiri sesi

### Untuk Mahasiswa
1. Menerima kartu identitas berisi QR Code dari dosen
2. Menunjukkan QR Code kepada dosen saat proses presensi berlangsung

---

## 🧪 Pengujian

Pengujian aplikasi dilakukan menggunakan metode **Black Box Testing**, yaitu pengujian fungsionalitas sistem tanpa memeriksa struktur kode internal. Skenario pengujian yang dilakukan meliputi:

- Login dosen dengan data valid dan tidak valid
- Kelola data Prodi, Mata Kuliah, dan Mahasiswa
- Generate QR Code mahasiswa
- Scan QR Code untuk presensi (valid dan tidak valid/tidak terdaftar)
- Pencatatan kehadiran secara manual
- Logout dari aplikasi

Seluruh skenario pengujian di atas dinyatakan **berhasil** sesuai dengan hasil yang diharapkan.

---

## 🏆 Keunggulan Aplikasi

1. **Absensi menggunakan QR Code** — proses presensi lebih cepat dan minim kecurangan
2. **Mendukung absensi manual** — sebagai cadangan jika QR Code bermasalah
3. **Pengelolaan data mahasiswa** — tambah, ubah, hapus dengan mudah
4. **Pengelolaan mata kuliah** — presensi terorganisir berdasarkan mata kuliah
5. **Generate QR Code otomatis** — identitas digital mahasiswa dibuat instan
6. **Penyimpanan data terintegrasi** — seluruh data tersimpan rapi di SQLite
7. **Antarmuka sederhana** — mudah digunakan tanpa pelatihan khusus
8. **Mengurangi kesalahan pencatatan kehadiran**

---

## 🤝 Kontribusi

1. Fork repository ini
2. Buat branch baru: `git checkout -b feature/nama-fitur`
3. Commit perubahan: `git commit -m 'Menambahkan fitur X'`
4. Push ke branch: `git push origin feature/nama-fitur`
5. Buat Pull Request

---

## 👥 Tim Pengembang

| Nama | Program Studi |
|------|----------------|
| **Aria Fikri Mahadinata** | Teknik Informatika |
| **Ahmad Zidan Tamimy** | Teknik Informatika |
| **Fabya Najwa Azhari** | Sistem Informasi |

**Institusi:** Sekolah Tinggi Teknologi Informasi NIIT I-Tech
**Mata Kuliah:** PPW (Perancangan dan Pemrograman Web) & PPWL (Perancangan dan Pemrograman Web Lanjut)
**Dosen Pembimbing:** Anjeng Puspita Ningrum, S.Kom & Desi Sihamita, S.Kom

---

## 📄 Lisensi

Proyek ini dibuat untuk keperluan akademik. Sesuaikan lisensi (misalnya MIT License) jika proyek akan dipublikasikan secara open-source.

---

## 📚 Daftar Pustaka

- Dicoding Indonesia. 2024. *Belajar Membuat Aplikasi Flutter untuk Pemula*.
- Google. 2024. *Dart Documentation*. https://dart.dev
- Google. 2024. *Flutter Documentation*. https://docs.flutter.dev
- SQLite Development Team. 2024. *SQLite Documentation*. https://www.sqlite.org/docs.html
- Rosa, A. S., & Shalahuddin, M. 2018. *Rekayasa Perangkat Lunak Terstruktur dan Berorientasi Objek*. Bandung: Informatika.

---

*Dibuat sebagai proyek akademik Sekolah Tinggi Teknologi Informasi NIIT I-Tech.*
