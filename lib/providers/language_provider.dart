import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:intl/intl.dart';

import '../core/localization/app_language.dart';
import '../core/localization/app_strings.dart';

/// Bahasa aktif aplikasi.
///
/// Dipakai di `main.dart` untuk memberi tahu Flutter bahasa mana yang harus
/// dipakai. Perubahan langsung menyebar ke seluruh layar karena semua teks
/// dibaca lewat `AppStrings.of(context)`.
final languageProvider = NotifierProvider<LanguageNotifier, AppLanguage>(
  LanguageNotifier.new,
);

class LanguageNotifier extends Notifier<AppLanguage> {
  /// Kunci penyimpanan di HP. Awalan `app_` agar mudah dibedakan.
  static const String storageKey = 'app_language';

  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  @override
  AppLanguage build() => AppLanguage.indonesia;

  /// Dipanggil sekali saat aplikasi dibuka.
  Future<void> load() async {
    try {
      final code = await _storage.read(key: storageKey);
      _apply(AppLanguage.fromCode(code));
    } catch (_) {
      // Penyimpanan gagal dibaca bukan alasan untuk menggagalkan aplikasi.
      _apply(AppLanguage.indonesia);
    }
  }

  /// Dipanggil saat pengguna memilih bahasa di halaman Profil > Bahasa.
  Future<void> setLanguage(AppLanguage language) async {
    _apply(language);

    try {
      await _storage.write(key: storageKey, value: language.code);
    } catch (_) {
      // Bahasa tetap berubah untuk sesi ini meskipun gagal menyimpan.
    }
  }

  void _apply(AppLanguage language) {
    state = language;

    // Supaya nama bulan dan format tanggal ikut bahasa yang dipilih.
    Intl.defaultLocale = language.code == 'en' ? 'en_US' : 'id_ID';

    aturBahasaTerjemahan(language.code);
  }
}
