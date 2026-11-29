import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/localization/app_strings.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_layout.dart';
import '../providers/auth_provider.dart';
import '../providers/booking_provider.dart';
import '../providers/chat_badge_provider.dart';
import '../providers/nav_provider.dart';
import '../widgets/bottom_nav_pill.dart';
import '../widgets/nav_items.dart';
import '../widgets/spoth_sidebar.dart';
import 'booking/booking_screen.dart';
import 'chat/chat_screen.dart';
import 'home/home_screen.dart';
import 'place/kelola_tempat_screen.dart';
import 'place/tempat_screen.dart';
import 'profile/profile_screen.dart';

class MainShell extends ConsumerWidget {
  const MainShell({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authNotifierProvider).user;
    final tabs = tabsForRole(user);
    final tab = ref.watch(mainNavIndexProvider);

    var index = tabs.indexOf(tab);
    if (index < 0) {
      index = 0;
    }

    final items = navItemsForRole(user, AppStrings.of(context));
    final badgeCount = ref.watch(bookingBadgeProvider);
    final badgeIndex = tabs.indexOf(MainTab.booking);
    final chatBadgeCount = ref.watch(chatBadgeProvider);
    final chatBadgeIndex = tabs.indexOf(MainTab.chat);

    final content = IndexedStack(
      index: index,
      children: [
        for (final item in tabs)
          switch (item) {
            MainTab.beranda => const HomeScreen(),
            MainTab.tempat => const TempatScreen(),
            MainTab.kelolaTempat => const KelolaTempatScreen(),
            MainTab.booking => const BookingScreen(),
            MainTab.chat => const ChatScreen(),
            MainTab.profil => const ProfileScreen(),
          },
      ],
    );

    final width = MediaQuery.sizeOf(context).width;
    final showSidebar = width >= AppWidth.sidebar;

    if (showSidebar) {
      return Scaffold(
        backgroundColor: AppColors.canvas,
        body: Row(
          children: [
            SpothSidebar(
              index: index,
              items: items,
              badgeIndex: badgeIndex,
              badgeCount: badgeCount,
              additionalBadgeCounts: {chatBadgeIndex: chatBadgeCount},
              expanded: ref.watch(sidebarExpandedProvider),
              onToggle: () => ref.read(sidebarExpandedProvider.notifier).toggle(),
              onChanged: (value) =>
                  ref.read(mainNavIndexProvider.notifier).setTab(tabs[value]),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Align(
                  alignment: Alignment.topCenter,
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 1120),
                    child: content,
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.canvas,
      body: SafeArea(
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1120),
            child: content,
          ),
        ),
      ),
      bottomNavigationBar: SpothBottomNav(
        index: index,
        items: items,
        badgeIndex: badgeIndex,
        badgeCount: badgeCount,
        additionalBadgeCounts: {chatBadgeIndex: chatBadgeCount},
        onChanged: (value) =>
            ref.read(mainNavIndexProvider.notifier).setTab(tabs[value]),
      ),
    );
  }
}
