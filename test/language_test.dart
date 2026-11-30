import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:spoth_umkm/core/localization/app_language.dart';
import 'package:spoth_umkm/core/localization/app_strings.dart';
import 'package:spoth_umkm/core/theme/app_theme.dart';
import 'package:spoth_umkm/providers/language_provider.dart';
import 'package:spoth_umkm/screens/profile/language_screen.dart';
import 'package:spoth_umkm/widgets/nav_items.dart';

/// Membungkus halaman dengan pengaturan bahasa yang sama seperti `main.dart`.
Widget _halaman(Widget child) {
  return ProviderScope(
    child: Consumer(
      builder: (context, ref, _) {
        final language = ref.watch(languageProvider);

        return MaterialApp(
          theme: AppTheme.lightTheme,
          locale: language.locale,
          supportedLocales: AppStrings.supportedLocales,
          localizationsDelegates: const [
            AppStrings.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          home: child,
        );
      },
    ),
  );
}

class _ContohTeks extends ConsumerWidget {
  const _ContohTeks();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(languageProvider);

    return Column(
      children: [
        TextButton(
          onPressed: () => ref
              .read(languageProvider.notifier)
              .setLanguage(AppLanguage.english),
          child: const Text('English'),
        ),
        Text('Bayar dengan Midtrans'.tr),
      ],
    );
  }
}

void main() {
  test('kode bahasa yang tidak dikenal kembali ke Indonesia', () {
    expect(AppLanguage.fromCode(null), AppLanguage.indonesia);
    expect(AppLanguage.fromCode('xx'), AppLanguage.indonesia);
    expect(AppLanguage.fromCode('en'), AppLanguage.english);
    expect(AppLanguage.english.locale, const Locale('en'));
  });

  test('teks berubah sesuai kode bahasa', () {
    const id = AppStrings('id');
    const en = AppStrings('en');

    expect(id.navHome, 'Beranda');
    expect(en.navHome, 'Home');
    expect(id.profileLanguage, 'Bahasa');
    expect(en.profileLanguage, 'Language');
    expect(en.languageName('en'), 'English');
  });

  test('label menu memakai bahasa yang dipilih', () {
    const id = AppStrings('id');
    const en = AppStrings('en');

    final menuId = navItemsForRole(null, id);
    final menuEn = navItemsForRole(null, en);

    expect(menuId.first.label, 'Beranda');
    expect(menuEn.first.label, 'Home');
  });

  test('terjemahan mengikuti bahasa aktif lalu kembali ke Indonesia', () {
    expect('Bayar dengan Midtrans'.tr, 'Bayar dengan Midtrans');

    aturBahasaTerjemahan('en');
    expect('Bayar dengan Midtrans'.tr, 'Pay with Midtrans');
    expect('Pembayaran'.tr, 'Payment');
    expect('Maksimal 6 '.tr + 'foto'.tr, 'Maximum 6 photos');

    aturBahasaTerjemahan('id');
    expect('Bayar dengan Midtrans'.tr, 'Bayar dengan Midtrans');
  });

  testWidgets('memilih English mengubah terjemahan seluruh aplikasi', (
    tester,
  ) async {
    aturBahasaTerjemahan('id');
    addTearDown(() => aturBahasaTerjemahan('id'));

    await tester.pumpWidget(_halaman(const _ContohTeks()));
    await tester.pumpAndSettle();

    expect(find.text('Bayar dengan Midtrans'), findsOneWidget);

    await tester.tap(find.text('English'));
    await tester.pumpAndSettle();

    expect(find.text('Pay with Midtrans'), findsOneWidget);
    expect(find.text('Bayar dengan Midtrans'), findsNothing);
  });

  testWidgets('halaman bahasa menampilkan dua pilihan dan bisa diganti', (
    tester,
  ) async {
    await tester.pumpWidget(_halaman(const LanguageScreen()));
    await tester.pumpAndSettle();

    expect(find.text('Pilih bahasa tampilan'), findsOneWidget);
    expect(find.text('Bahasa Indonesia'), findsOneWidget);
    expect(find.text('English'), findsOneWidget);

    await tester.tap(find.text('English'));
    await tester.pumpAndSettle();

    // Seluruh halaman langsung memakai bahasa Inggris.
    expect(find.text('Choose display language'), findsOneWidget);
    expect(find.text('Active'), findsOneWidget);
    expect(find.text('Pratinjau'), findsNothing);
  });
}
