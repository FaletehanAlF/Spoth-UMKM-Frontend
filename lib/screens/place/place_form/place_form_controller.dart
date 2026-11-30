import '../../../core/localization/app_strings.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:image_picker/image_picker.dart';

import '../../../core/constants/place_districts.dart';
import '../../../core/services/api_service.dart';
import '../../../core/services/permission_service.dart';
import '../../../core/services/place_service.dart';
import '../../../core/services/upload_service.dart';
import '../../../models/category_model.dart';
import '../../../models/place_model.dart';
import '../../../providers/auth_provider.dart';
import '../../../providers/place_provider.dart';
import '../../../widgets/category_picker.dart';
import 'place_fields.dart';

class HasilSimpan {
  const HasilSimpan(this.berhasil, this.pesan);

  final bool berhasil;
  final String pesan;
}

class PlaceFormController extends ChangeNotifier {
  PlaceFormController({required this.ref, this.placeId});

  final WidgetRef ref;
  String? placeId;

  static const int maxPhotos = 6;
  static const int maxPhotoBytes = 5 * 1024 * 1024;
  static const List<String> _allowedExtensions = [
    'jpg',
    'jpeg',
    'png',
    'webp',
  ];

  final namaController = TextEditingController();
  final deskripsiController = TextEditingController();
  final alamatController = TextEditingController();
  final hargaMingguanController = TextEditingController();
  final hargaBulananController = TextEditingController();
  final kategoriLainController = TextEditingController();
  final ImagePicker _picker = ImagePicker();

  String kecamatan = PlaceDistricts.defaultDistrict;
  String kategori = PlaceModel.kategoriValues.first;

  /// Paket yang ditawarkan tempat ini.
  bool paketMingguan = true;
  bool paketBulanan = false;

  /// Koordinat lokasi tempat (null bila pemilik belum mengisi).
  double? latitude;
  double? longitude;
  bool membacaLokasi = false;

  List<CategoryModel> categories = const [];
  bool categoriesLoading = false;
  String? categoriesError;
  final List<PhotoItem> photos = [];
  bool loading = false;
  bool submitting = false;
  String? loadError;

  bool get isEditing => (placeId ?? '').isNotEmpty;
  bool get kategoriLain => kategori == CategoryPicker.customValue;

  String get nilaiKategori =>
      kategoriLain ? kategoriLainController.text.trim() : kategori;

  Future<void> init() async {
    await _loadCategories();
    if (isEditing) {
      await _loadExisting();
    }
  }

  Future<void> _loadCategories() async {
    categoriesLoading = true;
    categoriesError = null;
    notifyListeners();

    try {
      categories = await ref.read(placeServiceProvider).listCategories();
    } on Exception catch (error) {
      categoriesError = _pesanError(error);
    } finally {
      categoriesLoading = false;
      notifyListeners();
    }
  }

  String _pesanError(Exception error) {
    if (error is ApiException) return error.message;
    if (error is FormatException) return 'Respons daftar kategori tidak valid'.tr;
    return 'Gagal memuat kategori'.tr;
  }

  Future<void> _loadExisting() async {
    loading = true;
    loadError = null;
    notifyListeners();

    try {
      final token = ref.read(authNotifierProvider.select((s) => s.token));
      final place = await ref
          .read(placeServiceProvider)
          .getPlaceDetail(id: placeId!, token: token);

      namaController.text = place.namaTempat;
      deskripsiController.text = place.deskripsi;
      alamatController.text = place.alamat;
      kecamatan = place.kecamatan;
      paketMingguan = place.hargaMingguan != null;
      paketBulanan = place.hargaBulanan != null;
      hargaMingguanController.text = place.hargaMingguan == null
          ? ''
          : _trimNumber(place.hargaMingguan!);
      hargaBulananController.text = place.hargaBulanan == null
          ? ''
          : _trimNumber(place.hargaBulanan!);
      kategori = place.kategori;
      latitude = place.latitude;
      longitude = place.longitude;
      if (!categories.any((item) => item.nama == place.kategori)) {
        kategori = CategoryModel.useLainya;
        kategoriLainController.text = place.kategori;
      }

      photos
        ..clear()
        ..addAll(place.foto.map((url) => PhotoItem.existing(url: url)));
    } catch (_) {
      loadError = 'Gagal memuat data tempat'.tr;
    } finally {
      loading = false;
      notifyListeners();
    }
  }

  String _trimNumber(double value) {
    return value == value.roundToDouble()
        ? value.round().toString()
        : value.toString();
  }

  double? parseHarga(String text) {
    final bersih = text.trim().replaceAll('.', '').replaceAll(',', '.');
    return bersih.isEmpty ? null : double.tryParse(bersih);
  }

  void setKategori(String value) {
    kategori = value;
    notifyListeners();
  }

  void setKecamatan(String value) {
    kecamatan = value;
    notifyListeners();
  }

  void setPaketMingguan(bool aktif) {
    paketMingguan = aktif;
    notifyListeners();
  }

  void setPaketBulanan(bool aktif) {
    paketBulanan = aktif;
    notifyListeners();
  }

  /// Ambil lokasi saat ini, isi koordinat, lalu isi alamat otomatis.
  Future<String?> gunakanLokasiSaatIni() async {
    membacaLokasi = true;
    notifyListeners();

    try {
      if (!await Geolocator.isLocationServiceEnabled()) {
        return 'Aktifkan layanan lokasi (GPS) dulu.'.tr;
      }

      var izin = await Geolocator.checkPermission();
      if (izin == LocationPermission.denied) {
        izin = await Geolocator.requestPermission();
      }

      if (izin == LocationPermission.denied ||
          izin == LocationPermission.deniedForever) {
        return 'Izin lokasi ditolak. Isi alamat manual atau beri izin.'.tr;
      }

      final posisi = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
        ),
      );

      latitude = posisi.latitude;
      longitude = posisi.longitude;

      await _isiAlamatDariKoordinat(posisi.latitude, posisi.longitude);

      return null;
    } catch (_) {
      return 'Gagal mengambil lokasi saat ini. Isi alamat manual.'.tr;
    } finally {
      membacaLokasi = false;
      notifyListeners();
    }
  }

  /// Isi koordinat dari alamat lengkap yang diketik pemilik.
  Future<String?> cariKoordinatDariAlamat() async {
    final alamat = alamatController.text.trim();
    if (alamat.isEmpty) {
      return 'Isi alamat lengkap dulu.'.tr;
    }

    membacaLokasi = true;
    notifyListeners();

    try {
      final hasil = await Geocoding().locationFromAddress(alamat);
      if (hasil.isEmpty) {
        return 'Koordinat tidak ditemukan untuk alamat ini.'.tr;
      }

      latitude = hasil.first.latitude;
      longitude = hasil.first.longitude;
      return null;
    } catch (_) {
      return 'Koordinat tidak ditemukan. Cek alamat atau isi manual.'.tr;
    } finally {
      membacaLokasi = false;
      notifyListeners();
    }
  }

  /// Hapus koordinat; tempat tetap punya alamat teks.
  void hapusLokasi() {
    latitude = null;
    longitude = null;
    notifyListeners();
  }

  /// Set koordinat dari peta; isi alamat otomatis.
  Future<void> setKoordinat(double lat, double lng) async {
    latitude = lat;
    longitude = lng;
    await _isiAlamatDariKoordinat(lat, lng);
    notifyListeners();
  }

bool _teksBersih(String? s) => s != null && s.trim().isNotEmpty;

  /// Reverse geocode: koordinat -> alamat lengkap (isi field Alamat).
  Future<void> _isiAlamatDariKoordinat(double lat, double lng) async {    try {
      final marks = await Geocoding().placemarkFromCoordinates(lat, lng);
      if (marks.isEmpty) return;

      final p = marks.first;
      final bagian = <String>[
        if (_teksBersih(p.street)) p.street!,
        if (_teksBersih(p.subLocality)) p.subLocality!,
        if (_teksBersih(p.locality)) p.locality!,
        if (_teksBersih(p.subAdministrativeArea)) p.subAdministrativeArea!,
        if (_teksBersih(p.administrativeArea)) p.administrativeArea!,
      ];

      final alamat = bagian.join(', ');
      if (alamat.isNotEmpty) alamatController.text = alamat;
    } catch (_) {
      // Alamat tetap bisa diisi manual.
    }
  }

  Future<String?> tambahFoto(ImageSource sumber) async {
    if (photos.length >= maxPhotos) {
      return 'Maksimal $maxPhotos foto.'.tr;
    }

    if (sumber == ImageSource.camera) {
      final izin = await PermissionService.ensureCameraPermission();
      if (!izin) return 'Izin kamera tidak diizinkan.'.tr;
    }

    try {
      final picked = await _picker.pickImage(
        source: sumber,
        maxWidth: 1600,
        imageQuality: 85,
      );
      if (picked == null) return null;

      if (await picked.length() > maxPhotoBytes) {
        return 'Ukuran foto maksimal ${maxPhotoBytes ~/ (1024 * 1024)} MB.'.tr;
      }

      final nama = picked.name.isNotEmpty
          ? picked.name
          : 'foto_${DateTime.now().millisecondsSinceEpoch}.jpg'.tr;
      final titik = nama.lastIndexOf('.');
      final ext = titik >= 0 ? nama.substring(titik + 1).toLowerCase() : '';

      if (!_allowedExtensions.contains(ext)) {
        return 'Format foto harus JPG, JPEG, PNG, atau WEBP.'.tr;
      }

      photos.add(
        PhotoItem.newLocal(bytes: await picked.readAsBytes(), filename: nama),
      );
      notifyListeners();
      return null;
    } catch (_) {
      return 'Gagal memilih foto. Coba lagi.'.tr;
    }
  }

  void hapusFoto(int index) {
    photos.removeAt(index);
    notifyListeners();
  }

  Future<HasilSimpan> simpan() async {
    if (submitting) {
      return HasilSimpan(false, 'Sedang menyimpan.'.tr);
    }

    if (photos.isEmpty) {
      return HasilSimpan(false, 'Tambahkan minimal 1 foto tempat.'.tr);
    }

    if (!paketMingguan && !paketBulanan) {
      return HasilSimpan(
        false,
        'Aktifkan minimal satu paket: mingguan atau bulanan.'.tr,
      );
    }

    final hargaMingguan = paketMingguan
        ? parseHarga(hargaMingguanController.text)
        : null;
    final hargaBulanan = paketBulanan
        ? parseHarga(hargaBulananController.text)
        : null;

    if (paketMingguan && (hargaMingguan == null || hargaMingguan <= 0)) {
      return HasilSimpan(false, 'Harga paket mingguan tidak valid.'.tr);
    }

    if (paketBulanan && (hargaBulanan == null || hargaBulanan <= 0)) {
      return HasilSimpan(false, 'Harga paket bulanan tidak valid.'.tr);
    }

    if (nilaiKategori.trim().isEmpty) {
      return HasilSimpan(false, 'Kategori tempat wajib diisi.'.tr);
    }

    if (nilaiKategori.trim().length > 50) {
      return HasilSimpan(false, 'Kategori maksimal 50 karakter.'.tr);
    }

    submitting = true;
    notifyListeners();

    try {
      final token = ref.read(authNotifierProvider.select((s) => s.token));
      if (token == null) {
        return HasilSimpan(false, 'Sesi login berakhir. Masuk ulang.'.tr);
      }

      final fotoUrls = <String>[
        for (final foto in photos)
          if (foto.url != null) foto.url!,
      ];

      for (final foto in photos) {
        if (foto.bytes == null) continue;

        try {
          final hasil = await ref
              .read(uploadServiceProvider)
              .uploadPhoto(
                token: token,
                filename: foto.filename ?? 'foto.jpg'.tr,
                bytes: foto.bytes!,
              );
          fotoUrls.add(hasil.secureUrl);
        } catch (_) {
          return HasilSimpan(
            false,
            'Gagal mengunggah foto. Periksa koneksi lalu coba lagi.'.tr,
          );
        }
      }

      final payload = <String, dynamic>{
        'nama_tempat': namaController.text.trim(),
        'kategori': nilaiKategori.trim(),
        'alamat': alamatController.text.trim(),
        'kecamatan': kecamatan,
        'harga_mingguan': hargaMingguan,
        'harga_bulanan': hargaBulanan,
        'latitude': latitude,
        'longitude': longitude,
        'deskripsi': deskripsiController.text.trim(),
        'foto': fotoUrls,
      };

      final service = ref.read(placeServiceProvider);

      if (isEditing) {
        await service.updatePlace(
          token: token,
          id: placeId!,
          payload: payload,
        );
      } else {
        await service.createPlace(token: token, payload: payload);
      }

      await ref.read(myPlacesProvider.notifier).refresh();
      await ref.read(hostSummaryProvider.notifier).refresh();
      await ref.read(tenantPlacesProvider.notifier).refresh();

      return HasilSimpan(
        true,
        isEditing ? 'Tempat berhasil diperbarui.'.tr : 'Tempat berhasil ditambahkan.'.tr,
      );
    } catch (_) {
      return HasilSimpan(false, 'Gagal menyimpan tempat. Coba lagi.'.tr);
    } finally {
      submitting = false;
      notifyListeners();
    }
  }

  @override
  void dispose() {
    for (final controller in [
      namaController,
      deskripsiController,
      alamatController,
      hargaMingguanController,
      hargaBulananController,
      kategoriLainController,
    ]) {
      controller.dispose();
    }
    super.dispose();
  }
}
