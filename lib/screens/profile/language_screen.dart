import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/localization/app_language.dart';
import '../../core/localization/app_strings.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_layout.dart';
import '../../providers/language_provider.dart';

/// Halaman pilih bahasa. Dibuka dari **Profil > Pengaturan > Bahasa**.
///
/// Susunannya sengaja tiga bagian saja supaya mudah dibaca:
/// 1. Penjelasan singkat.
/// 2. Dua pilihan bahasa sebagai kartu.
/// 3. Pratinjau label agar pengguna melihat hasilnya sebelum kembali.
class LanguageScreen extends ConsumerWidget {
  const LanguageScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = AppStrings.of(context);
    final active = ref.watch(languageProvider);

    return Scaffold(
      backgroundColor: AppColors.canvas,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: const BackButton(color: AppColors.charcoal),
        title: Text(
          t.languageTitle,
          style: const TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w700,
            color: AppColors.charcoal,
          ),
        ),
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(height: 1, thickness: 1, color: AppColors.softBorder),
        ),
      ),
      body: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.xl,
            AppSpacing.xxl,
            AppSpacing.xl,
            AppSpacing.mega,
          ),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: AppWidth.form),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _Pengantar(t: t),
                  const SizedBox(height: AppSpacing.xl),
                  _PilihanBahasa(
                    language: AppLanguage.indonesia,
                    title: t.languageIndonesianTitle,
                    subtitle: t.languageIndonesianSubtitle,
                    active: active == AppLanguage.indonesia,
                    onTap: () => _pilih(context, ref, AppLanguage.indonesia),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  _PilihanBahasa(
                    language: AppLanguage.english,
                    title: t.languageEnglishTitle,
                    subtitle: t.languageEnglishSubtitle,
                    active: active == AppLanguage.english,
                    onTap: () => _pilih(context, ref, AppLanguage.english),
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  _Pratinjau(t: t),
                  const SizedBox(height: AppSpacing.lg),
                  _CatatanForm(t: t),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _pilih(
    BuildContext context,
    WidgetRef ref,
    AppLanguage language,
  ) async {
    if (ref.read(languageProvider) == language) return;

    await ref.read(languageProvider.notifier).setLanguage(language);

    if (!context.mounted) return;
    final t = AppStrings.of(context);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            t.isEnglish ? 'Language changed to English.' : 'Bahasa diubah ke Indonesia.',
          ),
        ),
      );
  }
}

/// Kartu penjelasan di bagian atas.
class _Pengantar extends StatelessWidget {
  const _Pengantar({required this.t});

  final AppStrings t;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.xl),
      decoration: BoxDecoration(
        color: AppColors.lightOrange,
        borderRadius: BorderRadius.circular(AppRadius.xl),
        border: Border.all(color: AppColors.softBorder),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: const BoxDecoration(
              color: AppColors.white,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.translate_rounded,
              color: AppColors.primaryDeep,
              size: 22,
            ),
          ),
          const SizedBox(width: AppSpacing.lg),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  t.languageHeading,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.2,
                    color: AppColors.charcoal,
                  ),
                ),
                const SizedBox(height: AppSpacing.xxs),
                Text(
                  t.languageIntro,
                  style: const TextStyle(
                    fontSize: 12.5,
                    height: 1.45,
                    color: AppColors.secondaryText,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Satu kartu pilihan bahasa. Bisa ditekan di mana saja.
class _PilihanBahasa extends StatelessWidget {
  const _PilihanBahasa({
    required this.language,
    required this.title,
    required this.subtitle,
    required this.active,
    required this.onTap,
  });

  final AppLanguage language;
  final String title;
  final String subtitle;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final t = AppStrings.of(context);

    return Semantics(
      button: true,
      selected: active,
      label: title,
      child: Material(
        color: active ? AppColors.lightOrange : AppColors.white,
        borderRadius: BorderRadius.circular(AppRadius.xl),
        child: InkWell(
          borderRadius: BorderRadius.circular(AppRadius.xl),
          onTap: onTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 160),
            padding: const EdgeInsets.all(AppSpacing.xl),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppRadius.xl),
              border: Border.all(
                color: active ? AppColors.primaryOrange : AppColors.softBorder,
                width: active ? 1.6 : 1,
              ),
            ),
            child: Row(
              children: [
                _LencanaKode(kode: language.code.toUpperCase(), active: active),
                const SizedBox(width: AppSpacing.lg),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: AppColors.charcoal,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        subtitle,
                        style: const TextStyle(
                          fontSize: 12.5,
                          height: 1.4,
                          color: AppColors.secondaryText,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                if (active)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.primaryOrange,
                      borderRadius: BorderRadius.circular(AppRadius.pill),
                    ),
                    child: Text(
                      t.languageActive,
                      style: const TextStyle(
                        fontSize: 10.5,
                        fontWeight: FontWeight.w700,
                        color: AppColors.white,
                      ),
                    ),
                  )
                else
                  const Icon(
                    Icons.radio_button_unchecked,
                    size: 20,
                    color: AppColors.neutralBorder,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _LencanaKode extends StatelessWidget {
  const _LencanaKode({required this.kode, required this.active});

  final String kode;
  final bool active;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 46,
      height: 46,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: active ? AppColors.primaryDeep : AppColors.surfaceMuted,
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(
          color: active ? AppColors.primaryDeep : AppColors.softBorder,
        ),
      ),
      child: Text(
        kode,
        style: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w800,
          letterSpacing: 0.6,
          color: active ? AppColors.white : AppColors.secondaryText,
        ),
      ),
    );
  }
}

/// Kartu contoh label supaya pengguna melihat hasil sebelum kembali.
class _Pratinjau extends StatelessWidget {
  const _Pratinjau({required this.t});

  final AppStrings t;

  @override
  Widget build(BuildContext context) {
    final contoh = [
      (Icons.home_outlined, t.languagePreviewHome),
      (Icons.search, t.languagePreviewSearch),
      (Icons.receipt_long_outlined, t.languagePreviewBooking),
    ];

    return Container(
      padding: const EdgeInsets.all(AppSpacing.xl),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppRadius.xl),
        border: Border.all(color: AppColors.softBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            t.languagePreview,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: AppColors.charcoal,
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            children: [
              for (final item in contoh)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.md,
                    vertical: AppSpacing.xs,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceMuted,
                    borderRadius: BorderRadius.circular(AppRadius.pill),
                    border: Border.all(color: AppColors.softBorder),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        item.$1,
                        size: 14,
                        color: AppColors.primaryDeep,
                      ),
                      const SizedBox(width: AppSpacing.xs),
                      Text(
                        item.$2,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: AppColors.charcoal,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _CatatanForm extends StatelessWidget {
  const _CatatanForm({required this.t});

  final AppStrings t;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Icon(
          Icons.info_outline,
          size: 16,
          color: AppColors.secondaryText,
        ),
        const SizedBox(width: AppSpacing.sm),
        Expanded(
          child: Text(
            t.languageFormNote,
            style: const TextStyle(
              fontSize: 11.5,
              height: 1.45,
              color: AppColors.secondaryText,
            ),
          ),
        ),
      ],
    );
  }
}
