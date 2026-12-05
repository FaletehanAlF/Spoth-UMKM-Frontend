<div align="center">

<img
  width="180"
  src="assets/icons/spoth-umkm-logo.png"
  alt="Logo SPOTH UMKM"
/>

# SPOTH UMKM

**Sewa lapak usaha harian, mingguan, atau bulanan. Tanpa kontrak panjang.**

[Unduh APK Android v1.0.0](https://github.com/FaletehanAlF/Spoth-UMKM-Frontend/releases/latest) · [Lihat kode](https://github.com/FaletehanAlF/Spoth-UMKM-Frontend) · [API](https://github.com/FaletehanAlF/Spoth-UMKM-Backend)

Cukup buka tautan unduh di browser HP, pasang, lalu langsung pakai. Tanpa Play Store, tanpa build sendiri.

</div>

[![Flutter](https://img.shields.io/badge/Flutter-3.47-02569B?logo=flutter&logoColor=white)](https://flutter.dev)
[![Platform](https://img.shields.io/badge/Platform-Android%20%2B%20Web-3DDC84)](https://flutter.dev)
[![Tests](https://img.shields.io/badge/Widget%20test-77%20lulus-2EA043)](test)
[![Backend](https://img.shields.io/badge/API-Express%205%20%2B%20PostgreSQL-000000)](https://github.com/FaletehanAlF/Spoth-UMKM-Backend)

Backend: [FaletehanAlF/Spoth-UMKM-Backend](https://github.com/FaletehanAlF/Spoth-UMKM-Backend)

## Masalah yang diselesaikan

Pelaku UMKM yang butuh tempat usaha terjepit dua hal. Menyewa ruko permanen mahal dan kontraknya panjang, padahal banyak usaha hanya perlu lokasi untuk beberapa minggu atau satu akhir pekan. Di sisi lain, teras ruko, halaman toko, kantin, dan area bazar banyak yang menganggur karena pemiliknya tidak punya cara memasarkannya.

Proses sewanya masih manual. Calon penyewa bertanya satu per satu soal harga, fasilitas, dan apakah lapak masih kosong. Pemilik mencatat jadwal di buku, sehingga dua orang bisa menyewa lapak yang sama pada tanggal yang sama. Percakapan berpindah antara telepon dan chat pribadi, lalu hilang bersama riwayatnya.

Datanya mendukung skala masalah ini. Kementerian UMKM memperkirakan jumlah UMKM mencapai 56,14 juta unit usaha dengan sumbangan 59,64 persen terhadap PDB nasional (Peraturan Menteri UMKM Nomor 3 Tahun 2025).

## Solusi

SPOTH UMKM mempertemukan pemilik lapak (Host) dengan pelaku UMKM (Tenant) dalam satu aplikasi. Pemilik memasarkan tempat beserta foto, harga, dan titik peta. Penyewa mencari, menyaring, memesan, lalu membayar tanpa keluar aplikasi. Sistem memeriksa jadwal secara otomatis sehingga bentrok waktu ditolak sebelum pesanan dibuat.

Setelah pembayaran berhasil, penyewa menerima E-Pass berisi kode booking dan QR sebagai bukti sewa. Kedua pihak bisa berkomunikasi lewat chat yang tersimpan, dan setiap transaksi tercatat di riwayat.

## Fitur

### Untuk penyewa (Tenant)

- Mencari tempat lewat kata kunci, menyaring berdasarkan kategori, kecamatan, rentang harga, dan jenis durasi, lalu mengurutkan hasilnya
- Membuka detail tempat: foto, deskripsi, harga, alamat, peta, serta jadwal yang sudah terpakai
- Memesan dengan pratinjau biaya sebelum pesanan dikirim
- Membayar melalui Midtrans Snap
- Membuka E-Pass berisi kode booking dan QR setelah pesanan lunas
- Chat dengan pemilik, termasuk langsung dari halaman detail tempat sebelum memesan
- Melihat notifikasi dan riwayat penyewaan

### Untuk pemilik (Host)

- Dashboard berisi jumlah tempat, pesanan menunggu, pesanan lunas, pendapatan, dan grafik pendapatan enam bulan terakhir
- Menambah, mengubah, dan menghapus tempat beserta 1 sampai 6 foto, kategori, deskripsi, alamat, kecamatan, dan titik peta
- Mengatur paket harga mingguan dan/atau bulanan
- Melihat pesanan yang masuk pada tempatnya dan membatalkan bila perlu
- Chat dengan penyewa, memblokir kontak, dan membersihkan riwayat percakapan

### Untuk kedua peran

- Registrasi dan login dengan dua peran, sesi disimpan di penyimpanan aman perangkat
- Ubah profil: nama, nomor HP, dan foto
- Ganti bahasa antarmuka antara Indonesia dan Inggris tanpa perlu login ulang
- Notifikasi realtime saat ada pesan atau perubahan status pesanan
- Tema terang dengan satu warna aksen, dipakai konsisten di seluruh layar

## Aturan yang dipegang aplikasi

| Aturan | Nilai |
|---|---|
| Biaya admin per pesanan | Rp2.000, harga sewa tetap utuh milik pemilik |
| Batas durasi sekali pesan | 3 minggu atau 6 bulan |
| Hitungan hari | 1 minggu = 7 hari, 1 bulan = 30 hari, tanggal awal dan akhir ikut dihitung |
| Jadwal bentrok | Ditolak bila rentang tanggal beririsan dengan pesanan aktif pada tempat yang sama |
| E-Pass | Hanya terbuka saat status pesanan LUNAS |
| Foto tempat | 1 sampai 6 foto, maksimal 5 MB per foto |

## Tampilan responsif

Aplikasi memakai satu kode untuk ponsel dan browser. Sidebar muncul mulai lebar 900 px. Isi halaman berubah menjadi dua kolom mulai 860 px. Di bawah ambang itu layout memakai satu kolom, dan navigasi berpindah ke bilah bawah. Tata letak diuji pada 375 px, 1024 px, 1440x900, dan 1920x1080.

<img
  width="180"
  src="https://raw.githubusercontent.com/FaletehanAlF/Spoth-UMKM-Frontend/main/assets/icons/spoth-umkm-logo.png"
  alt="Logo SPOTH UMKM"
/>

# SPOTH UMKM

**Sewa lapak usaha harian, mingguan, atau bulanan. Tanpa kontrak panjang.**

[Unduh APK Android v1.0.0](https://github.com/FaletehanAlF/Spoth-UMKM-Frontend/releases/latest) · [Lihat kode](https://github.com/FaletehanAlF/Spoth-UMKM-Frontend) · [API](https://github.com/FaletehanAlF/Spoth-UMKM-Backend)

Cukup buka tautan unduh di browser HP, pasang, lalu langsung pakai. Tanpa Play Store, tanpa build sendiri.

</div>

## Kenapa SPOTH UMKM

| Masalah penyewa lapak | Cara SPOTH UMKM menyelesaikannya |
|---|---|
| Ruko permanen mahal, kontraknya panjang | Sewa harian, mingguan, atau bulanan sesuai kebutuhan |
| Harus tanya satu per satu soal harga dan ketersediaan | Semua harga, fasilitas, dan jadwal terpakai tampil di satu halaman |
| Takut jadwal bentrok karena catatan manual | Sistem menolak pesanan yang tanggalnya beririsan sebelum bayar |
| Bukti sewa hilang di riwayat chat | E-Pass berisi kode booking dan QR terbit otomatis setelah lunas |
| Komunikasi berpindah antara telepon dan chat pribadi | Chat tersimpan di aplikasi, notifikasi realtime |

## Screenshot & panduan singkat

Bagian ini diisi tangkapan layar beranda, detail tempat, dan E-Pass dari aplikasi yang sudah berjalan.

## Teknologi

| Bagian | Pilihan |
|---|---|
| Kerangka | Flutter 3.47, Dart |
| State management | flutter_riverpod 3.5 |
| Navigasi | go_router |
| HTTP | dio |
| Realtime | socket_io_client |
| Peta | google_maps_flutter dan flutter_map |
| Chat | flutter_chat_ui 2.11.1 |
| QR E-Pass | qr_flutter |
| Penyimpanan sesi | flutter_secure_storage |
| Notifikasi lokal | flutter_local_notifications |
| Pembayaran | Midtrans Snap lewat tautan pembayaran |
| Lokalisasi | intl dan flutter_localizations |

## Menjalankan

### Prasyarat

- Flutter 3.47 atau lebih baru
- Backend berjalan, dengan `PORT=3004` agar sesuai alamat bawaan aplikasi. Lihat [repo backend](https://github.com/FaletehanAlF/Spoth-UMKM-Backend)

### Langkah

```bash
flutter pub get
flutter run -d chrome
```

Untuk perangkat Android yang terhubung ke jaringan yang sama dengan laptop, arahkan alamat API ke IP laptop:

```bash
flutter run --dart-define=API_HOST=192.168.1.10
```

Tanpa `--dart-define`, aplikasi web memakai `http://localhost:3004/api` dan aplikasi Android memakai alamat LAN bawaan pada `lib/core/config/app_config.dart`.

## Coba langsung di Android

APK rilis bisa diunduh tanpa build sendiri:

[Unduh SPOTH UMKM v1.0.0 (APK, ±64 MB)](https://github.com/FaletehanAlF/Spoth-UMKM-Frontend/releases/latest)

Cara memasang:

1. Unduh berkas `spoth-umkm-1.0.0.apk` di halaman rilis.
2. Buka berkasnya dari aplikasi Files atau riwayat unduhan Chrome.
3. Android menampilkan peringatan "dilarang memasang aplikasi dari sumber tidak dikenal". Pilih **Setelan**, lalu aktifkan izin **Sumber tidak dikenal** hanya untuk aplikasi yang dipakai membuka APK (Chrome atau Files). Izin ini bisa dimatikan lagi setelah pemasangan.
4. Tekan **Pasang**, lalu buka aplikasinya.

Yang perlu diketahui sebelum memasang:

- Aplikasi langsung terhubung ke API produksi di Railway, jadi tidak perlu atur alamat server apa pun.
- Versi Android minimum 7.0 (API 24).
- APK ditandatangani dengan kunci debug, bukan kunci rilis Play Store. Konsekuensinya Android menolak pemasangan di atas versi lain yang bertanda tangan berbeda. Bila muncul galat "aplikasi tidak terpasang", hapus dulu versi lama lalu pasang ulang.
- Pemasangan lewat APK tidak otomatis diperbarui. Perbarui dengan mengunduh APK baru dari halaman rilis.
- Karena belum di Play Store, aplikasi tidak tersaring oleh pemeriksaan keamanan toko. Pasang hanya dari tautan resmi di repositori ini.

Bagi yang ingin memasang dari kode sumber, lanjutkan ke bagian berikut.

## Build rilis

APK Android:

```bash
flutter build apk --release --dart-define=API_URL=https://faletehanalf-production.up.railway.app/api
```

Hasilnya ada di `build/app/outputs/flutter-apk/app-release.apk`.

Web:

```bash
flutter build web --release --dart-define=API_URL=https://faletehanalf-production.up.railway.app/api
```

Folder `build/web` berisi berkas statis yang siap di-host.

## Struktur folder

```text
lib/
├── core/
│   ├── config/          alamat API dan daftar route
│   ├── constants/       gaya kategori dan daftar kecamatan
│   ├── localization/    kamus Indonesia dan Inggris
│   ├── services/        pemanggilan API, chat, notifikasi, pembayaran
│   ├── theme/           warna, tipografi, jarak, ambang lebar layar
│   └── utils/           format tanggal dan angka rupiah
├── models/              model data: tempat, pesanan, pembayaran, chat, E-Pass
├── providers/           state Riverpod per fitur
├── screens/             layar per fitur: auth, home, place, booking, chat, profil
├── widgets/             komponen yang dipakai ulang
└── main.dart            titik masuk aplikasi
```

## Pengujian

77 widget test pada 15 berkas, dijalankan dengan `flutter test`.

| Berkas | Yang dijaga |
|---|---|
| `tenant_home_test.dart` | Beranda tanpa overflow di ponsel dan web, dua kolom di layar lebar, hanya satu tautan Lihat semua, tanpa filter kategori, dan kemampuan mengosongkan pencarian |
| `place_detail_test.dart` | Detail tempat di tiga lebar layar, harga tampil sekali dekat judul, baris pemilik menggantikan rating, foto utama penuh lebar, geser foto, dan tombol chat dengan atau tanpa pesanan |
| `place_card_test.dart` | Kartu tempat aman di lebar sempit, menengah, dan lebar, serta lencana yang tidak muncul saat tempat kosong |
| `place_form_test.dart` | Field form aman di ponsel sempit, label harga per minggu dan per bulan, dan chip kategori tanpa ikon |
| `booking_grid_test.dart` | Dua kartu per baris di web dan satu di ponsel, judul bernama tempat dan penyewa, serta badge oranye untuk pesanan belum dibayar |
| `payment_screen_test.dart` | Tombol Midtrans tanpa overflow di ponsel, dua kolom di web, tombol Bayar saat belum ada transaksi, dan ceklis hijau saat lunas |
| `success_check_test.dart` | Centang sukses tetap hijau setelah animasi selesai |
| `riwayat_test.dart` | E-Pass untuk penyewa dan pemilik, nama penyewa pada riwayat pemilik, keadaan kosong, dan dua kartu per baris di web |
| `chat_screen_test.dart` | Jumlah pesan belum dibaca pada kartu dan badge ikon, dua panel di web, kontak tetap tampil setelah chat dibersihkan, dan tombol ESC menutup panel kanan |
| `chat_thread_test.dart` | Pesan tampil tanpa galat Material, header memakai nama lawan bicara, tombol kirim oranye dengan ikon putih, Enter mengirim, Shift dan Enter membuat baris baru, membersihkan chat, dan format waktu Hari ini atau Kemarin |
| `dashboard_zero_state_test.dart` | Dashboard aman saat pendapatan bulanan null, saat semua pendapatan nol, dan di layar lebar |
| `revenue_chart_test.dart` | Grafik tanpa overflow di ponsel, ketukan titik menampilkan nilai bulan yang benar, dan pesan jelas saat grafik kosong |
| `owner_place_list_test.dart` | Label status di ponsel dan dua kartu per baris di web |
| `nav_menu_test.dart` | Menu per peran: pemilik melihat Dashboard di detail tempat, penyewa tetap melihat Beranda |
| `language_test.dart` | Perubahan teks dan label menu mengikuti bahasa aktif, kembali ke Indonesia untuk kode tak dikenal, dan halaman bahasa menampilkan dua pilihan |

## Dokumentasi

Dokumen rekayasa disimpan sebagai berkas Word dan Excel di luar repositori karena ukurannya, dan tersedia dari penulis bila diperlukan.

- SRS SPOTH UMKM memuat ruang lingkup, kebutuhan fungsional dan non-fungsional, use case, 12 activity diagram, class diagram, ERD dengan notasi Chen, skema 11 tabel, hasil pengujian blackbox, dan langkah deployment.
- Rekap pengujian memuat 82 test case blackbox pada 21 modul dan 16 temuan bug beserta perbaikannya.
- Kode sumber API ada di [repo backend](https://github.com/FaletehanAlF/Spoth-UMKM-Backend), termasuk 35 berkas migrasi berurutan pada `database/migrations`.

## Penulis

Faletehan Al Farabi, XI RPL 2, SMK Taruna Bhakti Depok.
