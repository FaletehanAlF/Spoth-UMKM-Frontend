import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/localization/app_strings.dart';
import '../../core/theme/app_colors.dart';
import '../../models/user_model.dart';
import '../../providers/auth_provider.dart';
import '../../widgets/empty_state.dart';
import '../../widgets/place_catalog.dart';
import '../../widgets/spoth_app_bar.dart';

class TempatScreen extends ConsumerWidget {
  const TempatScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authNotifierProvider).user;
    final roleDikenal =
        user != null &&
        (user.role == UserModel.roleHost || user.role == UserModel.roleTenant);

    if (!roleDikenal) {
      return Scaffold(
        backgroundColor: AppColors.canvas,
        appBar: const SpothAppBar(showRiwayat: true, showNotification: true),
        body: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: EmptyState(
              icon: Icons.lock_outline,
              title: AppStrings.of(context).placeRoleUnknown,
              message: AppStrings.of(context).placeRoleUnknownMessage,
            ),
          ),
        ),
      );
    }

    return const _TempatKatalogPage();
  }
}

class _TempatKatalogPage extends StatelessWidget {
  const _TempatKatalogPage();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.canvas,
      appBar: const SpothAppBar(showRiwayat: true, showNotification: true),
      body: const SafeArea(child: PlaceCatalog()),
    );
  }
}
