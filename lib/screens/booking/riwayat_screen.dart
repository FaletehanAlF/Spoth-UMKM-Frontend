import '../../core/localization/app_strings.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/services/booking_service.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_layout.dart';
import '../../core/utils/format.dart';
import '../../models/booking_model.dart';
import '../../models/user_model.dart';
import '../../providers/auth_provider.dart';
import '../../providers/nav_provider.dart';
import '../../providers/riwayat_provider.dart';
import '../../widgets/empty_state.dart';
import '../../widgets/epass_sheet.dart';
import '../../widgets/place_grid_card.dart';
import '../../widgets/shimmer_loading.dart';
import '../../widgets/spoth_app_bar.dart';
import '../../widgets/spoth_sidebar_scaffold.dart';

class RiwayatScreen extends ConsumerStatefulWidget {
  const RiwayatScreen({super.key});

  @override
  ConsumerState<RiwayatScreen> createState() => _RiwayatScreenState();
}

class _RiwayatScreenState extends ConsumerState<RiwayatScreen> {
  bool _loading = true;
  String? _error;
  List<BookingModel> _items = const <BookingModel>[];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });

    try {
      final token = ref.read(authNotifierProvider.select((s) => s.token));
      if (token == null) {
        if (!mounted) return;
        setState(() => _loading = false);
        return;
      }

      final bookings = await ref
          .read(bookingServiceProvider)
          .listBookings(token: token);

      final lunas = bookings.where((b) => b.status == 'LUNAS').toList();

      if (!mounted) return;
      setState(() {
        _items = lunas;
        _loading = false;
      });

      await ref.read(riwayatBadgeProvider.notifier).markAllSeen();
      await ref.read(riwayatBadgeProvider.notifier).refresh();
    } on Exception catch (error) {
      if (!mounted) return;
      setState(() {
        _error = error.toString();
        _loading = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _error = 'Gagal memuat riwayat'.tr;
        _loading = false;
      });
    }
  }

  void _bukaEPass(BookingModel booking) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => EPassSheet(bookingId: booking.id),
    );
  }

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(authNotifierProvider).user;
    final isHost = user?.role == UserModel.roleHost;

    Widget dibatasi(Widget child) {
      return Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppWidth.page),
          child: child,
        ),
      );
    }

    final page = Scaffold(
      backgroundColor: AppColors.canvas,
      appBar: SpothAppBar(
        title: Text(isHost ? 'Riwayat Penyewaan'.tr : 'Riwayat Saya'.tr),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          tooltip: 'Kembali'.tr,
          onPressed: () {
            if (Navigator.of(context).canPop()) {
              Navigator.of(context).pop();
            } else {
              context.go('/home');
            }
          },
        ),
        actions: const [],
      ),
      body: _loading
          ? dibatasi(
              const SingleChildScrollView(
                padding: EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    PageTitleSkeleton(subtitleWidth: 150),
                    SizedBox(height: 18),
                    RiwayatListSkeleton(count: 4),
                  ],
                ),
              ),
            )
          : _error != null
          ? dibatasi(
              Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(20),
                  child: EmptyState(
                    icon: Icons.wifi_off,
                    title: _error!,
                    message: 'Periksa koneksi internet Anda lalu coba lagi.'.tr,
                    actionLabel: 'Coba Lagi'.tr,
                    onAction: _load,
                  ),
                ),
              ),
            )
          : _items.isEmpty
          ? dibatasi(
              Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 64,
                        height: 64,
                        decoration: const BoxDecoration(
                          color: AppColors.lightOrange,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.history_outlined,
                          size: 28,
                          color: AppColors.primaryDeep,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        isHost
                            ? 'Belum Ada Penyewaan Masuk'.tr
                            : 'Belum Ada Riwayat'.tr,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: AppColors.charcoal,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        isHost
                            ? 'Penyewaan dari penyewa akan tampil di sini '
                                  'setelah lunas.'.tr
                            : 'Penyewaan yang sudah lunas akan tampil di sini.'.tr,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 13,
                          height: 1.5,
                          color: AppColors.secondaryText,
                        ),
                      ),
                      const SizedBox(height: 18),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 10,
                          ),
                          minimumSize: const Size(0, 44),
                          visualDensity: VisualDensity.compact,
                          textStyle: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        onPressed: () {
                          ref
                              .read(mainNavIndexProvider.notifier)
                              .setTab(
                                isHost ? MainTab.booking : MainTab.tempat,
                              );
                          context.go('/home');
                        },
                        child: Text(
                          isHost ? 'Lihat Penyewaan Masuk'.tr : 'Cari Tempat'.tr,
                          maxLines: 1,
                          softWrap: false,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            )
          : dibatasi(
              RefreshIndicator(
                color: AppColors.primaryDeep,
                onRefresh: _load,
                child: SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      final duaKolom = constraints.maxWidth >= 700;
                      final lebarKartu = duaKolom
                          ? (constraints.maxWidth - 12) / 2
                          : constraints.maxWidth;

                      return Wrap(
                        spacing: 12,
                        runSpacing: 12,
                        children: [
                          for (final booking in _items)
                            SizedBox(
                              width: lebarKartu,
                              child: _RiwayatCard(
                                booking: booking,
                                isHost: isHost,
                                onLihatEPass: () => _bukaEPass(booking),
                              ),
                            ),
                        ],
                      );
                    },
                  ),
                ),
              ),
            ),
    );

    return SpothSidebarScaffold(activeTab: MainTab.booking, child: page);
  }
}

class _RiwayatCard extends StatelessWidget {
  const _RiwayatCard({
    required this.booking,
    required this.isHost,
    required this.onLihatEPass,
  });

  final BookingModel booking;
  final bool isHost;
  final VoidCallback onLihatEPass;

  @override
  Widget build(BuildContext context) {
    final judul = isHost
        ? (booking.namaTempat ?? 'Tempat'.tr)
        : (booking.namaTempat ?? 'Tempat usaha'.tr);
    final penyewa = booking.namaTenant ?? 'Penyewa'.tr;

    return InkWell(
      onTap: () => context.push('/place-detail?id=${booking.placeId}'),
      borderRadius: BorderRadius.circular(AppRadius.lg),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(AppRadius.lg),
          border: Border.all(color: AppColors.softBorder),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: SizedBox(
                    width: 72,
                    height: 72,
                    child: booking.firstFoto != null
                        ? Image.network(
                            booking.firstFoto!,
                            fit: BoxFit.cover,
                            errorBuilder: (_, _, _) =>
                                const PlacePhotoPlaceholder(),
                          )
                        : const PlacePhotoPlaceholder(),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        judul,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 15.5,
                          fontWeight: FontWeight.w700,
                          letterSpacing: -0.15,
                          color: AppColors.charcoal,
                        ),
                      ),
                      const SizedBox(height: 3),
                      if (isHost)
                        Text(
                          'Penyewa: $penyewa'.tr,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppColors.secondaryText,
                          ),
                        ),
                      const SizedBox(height: 4),
                      Text(
                        'Kode: ${booking.kodeBooking ?? '-'}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 11.5,
                          color: AppColors.secondaryText,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                _StatusBadge(label: booking.displayStatusLabel),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                const Icon(
                  Icons.calendar_month_outlined,
                  size: 15,
                  color: AppColors.secondaryText,
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    '${formatDateString(booking.tanggalMulai)} – '
                    '${formatDateString(booking.tanggalSelesai)}'.tr,
                    style: const TextStyle(
                      fontSize: 12,
                      height: 1.4,
                      color: AppColors.secondaryText,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        formatRupiah(booking.totalHarga),
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          letterSpacing: -0.2,
                          color: AppColors.charcoal,
                        ),
                      ),
                      if (booking.adminFee > 0)
                        Text(
                          'Termasuk biaya admin '
                          '${formatRupiah(booking.adminFee)}'.tr,
                          style: const TextStyle(
                            fontSize: 11,
                            color: AppColors.secondaryText,
                          ),
                        ),
                      if (isHost) ...[
                        const SizedBox(height: 4),
                        Text(
                          'Biaya admin platform '
                          '${formatRupiah(booking.komisiPlatform)} '
                          'dipotong dari total pembayaran'.tr,
                          style: const TextStyle(
                            fontSize: 11,
                            color: AppColors.secondaryText,
                          ),
                        ),
                        Text(
                          'Pendapatan pemilik '
                          '${formatRupiah(booking.pendapatanHost)}'.tr,
                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: AppColors.primaryOrange,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                if (booking.epassTersedia)
                  OutlinedButton.icon(
                    onPressed: onLihatEPass,
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.primaryInk,
                      side: const BorderSide(color: AppColors.neutralBorder),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(AppRadius.sm),
                      ),
                      minimumSize: const Size(0, 40),
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                    ),
                    icon: const Icon(Icons.qr_code_2, size: 16),
                    label: Text('E-Pass'.tr),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _StatusBadge extends StatelessWidget {
  const _StatusBadge({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.lightOrange,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        label,
        style: const TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.2,
          color: AppColors.primaryOrange,
        ),
      ),
    );
  }
}
