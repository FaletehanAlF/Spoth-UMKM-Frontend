import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/date_symbol_data_local.dart';

import 'core/config/app_config.dart';
import 'core/config/app_router.dart';
import 'core/localization/app_strings.dart';
import 'core/theme/app_theme.dart';
import 'providers/auth_provider.dart';
import 'providers/language_provider.dart';
import 'providers/notification_realtime_provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Siapkan nama bulan/hari untuk kedua bahasa sebelum layar pertama dibuka.
  await initializeDateFormatting('id_ID');
  await initializeDateFormatting('en_US');

  // Pulihkan sesi sebelum runApp agar refresh di web tidak mengeluarkan
  // pengguna yang masih login (token tetap tersimpan di secure storage).
  final container = ProviderContainer();
  await container.read(languageProvider.notifier).load();
  try {
    await container.read(authNotifierProvider.notifier).restoreSession();
  } catch (_) {
    // Abaikan; aplikasi tetap berjalan dan pengguna diarahkan ke login.
  }

  runApp(
    UncontrolledProviderScope(container: container, child: const SpothApp()),
  );
}

class SpothApp extends ConsumerWidget {
  const SpothApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(notificationRealtimeProvider);

    // Bahasa aktif disimpan di provider ini, jadi mengubahnya langsung
    // memperbarui seluruh layar tanpa restart aplikasi.
    final language = ref.watch(languageProvider);

    return MaterialApp.router(
      // Kunci ikut bahasa: saat bahasa diganti, seluruh pohon widget dibangun
      // ulang sehingga setiap teks (termasuk yang memakai `.tr`) ikut berubah.
      key: ValueKey(language.code),
      title: AppConfig.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      locale: language.locale,
      supportedLocales: AppStrings.supportedLocales,
      localizationsDelegates: const [
        AppStrings.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      routerConfig: appRouter,
    );
  }
}
