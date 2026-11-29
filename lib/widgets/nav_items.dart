import 'package:flutter/material.dart';

import '../core/localization/app_strings.dart';
import '../models/user_model.dart';
import '../providers/nav_provider.dart';

/// Satu tombol navigasi beserta ikon dan labelnya.
class NavItemData {
  const NavItemData({
    required this.icon,
    required this.activeIcon,
    required this.label,
    String? shortLabel,
  }) : shortLabel = shortLabel ?? label;

  final IconData icon;
  final IconData activeIcon;

  /// Label panjang, dipakai di sidebar dan tooltip.
  final String label;

  /// Label pendek, dipakai di navigasi bawah HP.
  final String shortLabel;
}

/// Menu navigasi dengan label bahasa Indonesia (cadangan).
///
/// Aplikasi memakai [navItemsForRole] agar label ikut bahasa pengguna; map ini
/// dipertahankan untuk test dan pemakaian yang tidak butuh konteks bahasa.
const Map<MainTab, NavItemData> kNavItems = {
  MainTab.beranda: NavItemData(
    icon: Icons.home_outlined,
    activeIcon: Icons.home,
    label: 'Beranda',
  ),
  MainTab.tempat: NavItemData(
    icon: Icons.storefront_outlined,
    activeIcon: Icons.storefront,
    label: 'Tempat',
  ),
  MainTab.kelolaTempat: NavItemData(
    icon: Icons.business_outlined,
    activeIcon: Icons.business,
    label: 'Kelola Tempat',
    shortLabel: 'Kelola',
  ),
  MainTab.booking: NavItemData(
    icon: Icons.receipt_long_outlined,
    activeIcon: Icons.receipt_long,
    label: 'Booking',
  ),
  MainTab.chat: NavItemData(
    icon: Icons.chat_bubble_outline,
    activeIcon: Icons.chat_bubble,
    label: 'Chat',
  ),
  MainTab.profil: NavItemData(
    icon: Icons.person_outline,
    activeIcon: Icons.person,
    label: 'Profil',
  ),
};

/// Menu navigasi sesuai peran.
///
/// Pemilik (HOST) memakai tab pertama sebagai **Dashboard** karena isinya
/// ringkasan usaha, bukan beranda katalog. Penyewa (TENANT) tetap memakai
/// **Beranda**.
///
/// Label dibaca dari [AppStrings] supaya ikut bahasa yang dipilih pengguna.
List<NavItemData> navItemsForRole(UserModel? user, AppStrings t) {
  final isHost = user?.role == UserModel.roleHost;
  final items = <NavItemData>[];

  for (final tab in tabsForRole(user)) {
    switch (tab) {
      case MainTab.beranda:
        items.add(
          NavItemData(
            icon: isHost
                ? Icons.space_dashboard_outlined
                : Icons.home_outlined,
            activeIcon: isHost ? Icons.space_dashboard : Icons.home,
            label: isHost ? t.navDashboard : t.navHome,
          ),
        );
      case MainTab.tempat:
        items.add(
          NavItemData(
            icon: Icons.storefront_outlined,
            activeIcon: Icons.storefront,
            label: t.navPlaces,
          ),
        );
      case MainTab.kelolaTempat:
        items.add(
          NavItemData(
            icon: Icons.business_outlined,
            activeIcon: Icons.business,
            label: t.navManagePlaces,
            shortLabel: t.navManagePlacesShort,
          ),
        );
      case MainTab.booking:
        items.add(
          NavItemData(
            icon: Icons.receipt_long_outlined,
            activeIcon: Icons.receipt_long,
            label: t.navBooking,
          ),
        );
      case MainTab.chat:
        items.add(
          NavItemData(
            icon: Icons.chat_bubble_outline,
            activeIcon: Icons.chat_bubble,
            label: t.navChat,
          ),
        );
      case MainTab.profil:
        // Profil tidak ditampilkan di menu utama; dibuka dari avatar.
        break;
    }
  }

  return items;
}
