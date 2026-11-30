import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:go_router/go_router.dart';

import '../../core/localization/app_strings.dart';
import '../../core/theme/app_colors.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  static const _storage = FlutterSecureStorage();
  static const _completedKey = 'onboarding_completed';

  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<_OnboardingPage> _pages = const [
    _OnboardingPage(
      imagePath: 'assets/referensi/onboarding 1.png',
      titleKey: _OnboardingKey.title1,
      subtitleKey: _OnboardingKey.subtitle1,
    ),
    _OnboardingPage(
      imagePath: 'assets/referensi/onboarding 2.png',
      titleKey: _OnboardingKey.title2,
      subtitleKey: _OnboardingKey.subtitle2,
    ),
    _OnboardingPage(
      imagePath: 'assets/referensi/onboarding 3.png',
      titleKey: _OnboardingKey.title3,
      subtitleKey: _OnboardingKey.subtitle3,
    ),
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _complete() async {
    await _storage.write(key: _completedKey, value: 'true');
    if (!mounted) return;
    context.go('/login');
  }

  void _next() {
    if (_currentPage < _pages.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      _complete();
    }
  }

  @override
  Widget build(BuildContext context) {
    final isLast = _currentPage == _pages.length - 1;
    final t = AppStrings.of(context);

    return Scaffold(
      backgroundColor: AppColors.canvas,
      body: SafeArea(
        child: Column(
          children: [
            Align(
              alignment: Alignment.topRight,
              child: MouseRegion(
                cursor: SystemMouseCursors.click,
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: _complete,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                    child: Text(
                      t.onboardingSkip,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primaryInk,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: _pages.length,
                onPageChanged: (index) => setState(() => _currentPage = index),
                itemBuilder: (context, index) {
                  final page = _pages[index];
                  return LayoutBuilder(
                    builder: (context, constraints) {
                      final double iconSize = (constraints.maxHeight * 0.28)
                          .clamp(72.0, 120.0)
                          .toDouble();

                      return SingleChildScrollView(
                        child: ConstrainedBox(
                          constraints: BoxConstraints(
                            minHeight: constraints.maxHeight,
                          ),
                          child: Center(
                            child: ConstrainedBox(
                              constraints: const BoxConstraints(maxWidth: 520),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 24,
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    if (page.imagePath != null)
                                      Image.asset(
                                        page.imagePath!,
                                        width: iconSize * 2.2,
                                        height: iconSize * 2.2,
                                        fit: BoxFit.contain,
                                      )
                                    else
                                      Icon(
                                        page.icon!,
                                        size: iconSize,
                                        color: AppColors.primaryDeep,
                                      ),
                                    SizedBox(height: iconSize * 0.25),
                                    Text(
                                      _titleFor(t, page.titleKey),
                                      textAlign: TextAlign.center,
                                      style: const TextStyle(
                                        fontSize: 21,
                                        height: 1.25,
                                        letterSpacing: -0.3,
                                        fontWeight: FontWeight.w700,
                                        color: AppColors.charcoal,
                                      ),
                                    ),
                                    const SizedBox(height: 12),
                                    Text(
                                      _subtitleFor(t, page.subtitleKey),
                                      textAlign: TextAlign.center,
                                      style: const TextStyle(
                                        fontSize: 14,
                                        height: 1.6,
                                        color: AppColors.secondaryText,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(_pages.length, (index) {
                final active = index == _currentPage;
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: active ? 20 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: active
                        ? AppColors.primaryDeep
                        : AppColors.neutralBorder,
                    borderRadius: BorderRadius.circular(4),
                  ),
                );
              }),
            ),
            const SizedBox(height: 24),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 520),
                  child: SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _next,
                      child: Text(isLast ? t.onboardingStart : t.onboardingNext),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OnboardingPage {
  const _OnboardingPage({
    this.icon,
    this.imagePath,
    required this.titleKey,
    required this.subtitleKey,
  }) : assert(icon != null || imagePath != null);

  final IconData? icon;
  final String? imagePath;
  final _OnboardingKey titleKey;
  final _OnboardingKey subtitleKey;
}

enum _OnboardingKey {
  title1,
  subtitle1,
  title2,
  subtitle2,
  title3,
  subtitle3,
}

String _titleFor(AppStrings t, _OnboardingKey key) {
  return switch (key) {
    _OnboardingKey.title1 => t.onboarding1Title,
    _OnboardingKey.title2 => t.onboarding2Title,
    _OnboardingKey.title3 => t.onboarding3Title,
    _ => '',
  };
}

String _subtitleFor(AppStrings t, _OnboardingKey key) {
  return switch (key) {
    _OnboardingKey.subtitle1 => t.onboarding1Subtitle,
    _OnboardingKey.subtitle2 => t.onboarding2Subtitle,
    _OnboardingKey.subtitle3 => t.onboarding3Subtitle,
    _ => '',
  };
}
