# Testing Frontend (Flutter)

## Prasyarat
- Flutter SDK terpasang
- Backend berjalan di `http://localhost:3004` (atau sesuaikan `lib/core/config/app_config.dart`)

## Pengujian Otomatis
```bash
flutter analyze
flutter test
flutter build web --release
```

## Checklist Manual
- [ ] Login dan register berhasil
- [ ] Dashboard menampilkan KPI dan grafik pendapatan bersih
- [ ] Profil mode lihat + Edit Profil berfungsi
- [ ] CRUD tempat + kategori "Lainnya" berfungsi
- [ ] Booking dan riwayat tampil benar
- [ ] Empty state tampil bersih (tanpa border abu-abu)
- [ ] Layout responsif di mobile dan web (tanpa overflow)
- [ ] Tombol Keluar berwarna merah #FF0000

## Catatan
- `lib/core/config/app_config.dart` ikut di-commit karena berisi alamat API bawaan yang dipakai bersama. Alamat khusus mesin diisi lewat `--dart-define=API_HOST` atau `--dart-define=API_URL`.
- Seluruh 77 widget test pada 15 berkas lulus dengan `flutter test`. Rinciannya ada pada tabel pengujian di `README.md`.
