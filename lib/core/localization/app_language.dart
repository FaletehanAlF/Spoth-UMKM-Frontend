import 'package:flutter/widgets.dart';

/// Bahasa yang bisa dipilih pengguna.
///
/// Sengaja dibuat sederhana: hanya dua bahasa, masing-masing punya kode
/// standar (`id` dan `en`) yang dipakai Flutter untuk memilih terjemahan.
enum AppLanguage {
  indonesia('id'),
  english('en');

  const AppLanguage(this.code);

  /// Kode bahasa standar, misalnya `id` atau `en`.
  final String code;

  Locale get locale => Locale(code);

  /// Membaca kode dari penyimpanan. Kode yang tidak dikenal dianggap Indonesia.
  static AppLanguage fromCode(String? code) {
    return code == 'en' ? AppLanguage.english : AppLanguage.indonesia;
  }
}
