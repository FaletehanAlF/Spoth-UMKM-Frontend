import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

/// Kumpulan teks aplikasi dalam dua bahasa.
///
/// Cara pakai di layar:
/// ```dart
/// final t = AppStrings.of(context);
/// Text(t.navHome)
/// ```
///
/// Kenapa memakai getter, bukan file JSON?
/// - Salah ketik nama teks langsung ketahuan saat `flutter analyze`.
/// - Tidak ada "kunci" yang muncul di layar kalau lupa menerjemahkan.
/// - Pemula cukup menambah satu baris `isEnglish ? '...' : '...'`.
class AppStrings {
  const AppStrings(this.languageCode);

  final String languageCode;

  bool get isEnglish => languageCode == 'en';

  static const List<Locale> supportedLocales = [Locale('id'), Locale('en')];

  /// Mengambil teks sesuai bahasa aktif.
  ///
  /// Jika dipakai di luar aplikasi (misalnya widget test tanpa delegate),
  /// otomatis memakai bahasa Indonesia agar test lama tetap berjalan.
  static AppStrings of(BuildContext context) {
    return Localizations.of<AppStrings>(context, AppStrings) ??
        const AppStrings('id');
  }

  static const LocalizationsDelegate<AppStrings> delegate =
      _AppStringsDelegate();

  // ---------------------------------------------------------------------------
  // Umum
  // ---------------------------------------------------------------------------

  String get commonCancel => isEnglish ? 'Cancel' : 'Batal';
  String get commonYes => isEnglish ? 'Yes' : 'Ya';
  String get commonRetry => isEnglish ? 'Try again' : 'Coba lagi';
  String get commonClose => isEnglish ? 'Close' : 'Tutup';

  // ---------------------------------------------------------------------------
  // Navigasi
  // ---------------------------------------------------------------------------

  String get navHome => isEnglish ? 'Home' : 'Beranda';
  String get navPlaces => isEnglish ? 'Places' : 'Tempat';
  String get navManagePlaces => isEnglish ? 'Manage Places' : 'Kelola Tempat';
  String get navManagePlacesShort => isEnglish ? 'Manage' : 'Kelola';
  String get navBooking => isEnglish ? 'Bookings' : 'Booking';
  String get navChat => 'Chat';
  String get navProfile => isEnglish ? 'Profile' : 'Profil';
  String get navDashboard => 'Dashboard';

  String get sidebarExplore => isEnglish ? 'Explore' : 'Jelajahi';
  String get sidebarCollapse => isEnglish ? 'Collapse menu' : 'Kecilkan menu';
  String get sidebarExpand => isEnglish ? 'Show menu labels' : 'Buka nama menu';

  // ---------------------------------------------------------------------------
  // Profil
  // ---------------------------------------------------------------------------

  String get profileLoginRequired => isEnglish
      ? 'Please log in to view your profile.'
      : 'Silakan login untuk melihat profil Anda.';

  String get profileSettingsTitle => isEnglish ? 'Settings' : 'Pengaturan';
  String get profileSettingsSubtitle => isEnglish
      ? 'Adjust the app display to your needs.'
      : 'Atur tampilan aplikasi sesuai kebutuhanmu.';

  String get profileLanguage => isEnglish ? 'Language' : 'Bahasa';
  String get profileLanguageSubtitle => isEnglish
      ? 'Change the display language of the app.'
      : 'Ubah bahasa tampilan aplikasi.';

  String get profileAccountTitle => isEnglish ? 'Account' : 'Akun';
  String get profileLogout => isEnglish ? 'Log out' : 'Keluar';
  String get profileLogoutConfirm =>
      isEnglish ? 'Log out of your account?' : 'Keluar dari akun?';

  String get profilePersonalInfo =>
      isEnglish ? 'Personal Information' : 'Informasi Pribadi';
  String get profilePersonalInfoSubtitle => isEnglish
      ? 'Data used for your rental needs.'
      : 'Data yang dipakai untuk kebutuhan penyewaan.';

  String get profileEmail => 'Email';
  String get profilePhone => isEnglish ? 'Phone number' : 'No. HP';
  String get profileNotFilled => isEnglish ? 'Not set' : 'Belum diisi';
  String get profileJoined => isEnglish ? 'Joined' : 'Bergabung';

  String get profileRoleHost => isEnglish ? 'Place Owner' : 'Pemilik Tempat';
  String get profileRoleTenant => isEnglish ? 'Tenant' : 'Penyewa';

  String get profileEdit => isEnglish ? 'Edit Profile' : 'Edit Profil';
  String get profileEditTitle => isEnglish ? 'Edit Profile' : 'Edit Profil';
  String get profileEditSubtitle => isEnglish
      ? 'Update the data below, then save to apply the changes.'
      : 'Perbarui data di bawah, lalu simpan untuk menerapkan perubahan.';

  String get profileFullName => isEnglish ? 'Full Name' : 'Nama Lengkap';
  String get profileNameRequired =>
      isEnglish ? 'Name is required' : 'Nama wajib diisi';
  String get profileNameMin => isEnglish
      ? 'Name must be at least 5 characters'
      : 'Nama minimal 5 karakter';
  String get profileEmailLocked => isEnglish
      ? 'Email cannot be changed from this page.'
      : 'Email tidak dapat diubah dari halaman ini.';
  String get profilePhoneHint =>
      isEnglish ? 'Example: 081234567890' : 'Contoh: 081234567890';

  String get profileSaveChanges =>
      isEnglish ? 'Save Changes' : 'Simpan Perubahan';
  String get profileSaved =>
      isEnglish ? 'Profile saved successfully.' : 'Profil berhasil disimpan.';
  String get profileSaveFailed => isEnglish
      ? 'Failed to save profile. Try again.'
      : 'Gagal menyimpan profil. Coba lagi.';

  String get profileChangePhoto =>
      isEnglish ? 'Change profile photo' : 'Ganti foto profil';
  String get profileCamera => isEnglish ? 'Camera' : 'Kamera';
  String get profileCameraSubtitle =>
      isEnglish ? 'Take a new photo' : 'Ambil foto baru';
  String get profileGallery => isEnglish ? 'Gallery' : 'Galeri';
  String get profileGallerySubtitle =>
      isEnglish ? 'Choose from storage' : 'Pilih dari penyimpanan';

  String get profileChangePhotoTooltip =>
      isEnglish ? 'Change photo' : 'Ganti foto';
  String get profileUploading => isEnglish ? 'Uploading...' : 'Mengunggah...';
  String get profileChangePhotoButton =>
      isEnglish ? 'Change Photo' : 'Ganti Foto';
  String get profileDeletePhotoTooltip =>
      isEnglish ? 'Remove photo' : 'Hapus foto';
  String get profilePhotoNote => isEnglish
      ? 'The new photo is applied after you tap Save Changes.'
      : 'Foto baru diterapkan setelah kamu menekan Simpan Perubahan.';

  String get profileCameraPermission => isEnglish
      ? 'Camera permission was denied.'
      : 'Izin kamera tidak diizinkan.';
  String get profileGalleryPermission => isEnglish
      ? 'Gallery permission was denied.'
      : 'Izin galeri tidak diizinkan.';
  String get profilePhotoReady => isEnglish
      ? 'Photo is ready. Tap Save Changes to apply it.'
      : 'Foto siap. Tekan Simpan Perubahan untuk menerapkan.';
  String get profilePhotoUploadFailed => isEnglish
      ? 'Failed to upload photo. Try again.'
      : 'Gagal mengunggah foto. Coba lagi.';

  // ---------------------------------------------------------------------------
  // Halaman bahasa
  // ---------------------------------------------------------------------------

  String get languageTitle => isEnglish ? 'Language' : 'Bahasa';
  String get languageHeading =>
      isEnglish ? 'Choose display language' : 'Pilih bahasa tampilan';
  String get languageIntro => isEnglish
      ? 'The selected language applies to the whole app and is saved on this device.'
      : 'Bahasa yang dipilih berlaku untuk seluruh aplikasi dan tersimpan di perangkat ini.';

  String get languageIndonesianTitle => 'Bahasa Indonesia';
  String get languageEnglishTitle => 'English';

  String get languageIndonesianSubtitle => isEnglish
      ? 'The whole app is shown in Indonesian.'
      : 'Seluruh tampilan memakai bahasa Indonesia.';
  String get languageEnglishSubtitle => isEnglish
      ? 'The whole app is shown in English.'
      : 'Seluruh tampilan memakai bahasa Inggris.';

  String get languageActive => isEnglish ? 'Active' : 'Aktif';

  String get languagePreview => isEnglish ? 'Preview' : 'Pratinjau';
  String get languagePreviewHome => isEnglish ? 'Home' : 'Beranda';
  String get languagePreviewSearch =>
      isEnglish ? 'Search places' : 'Cari tempat';
  String get languagePreviewBooking =>
      isEnglish ? 'Booking history' : 'Riwayat booking';

  String get languageFormNote => isEnglish
      ? 'Add and edit place forms stay in Indonesian.'
      : 'Form tambah dan edit tempat tetap memakai bahasa Indonesia.';

  // ---------------------------------------------------------------------------
  // Beranda penyewa & katalog tempat
  // ---------------------------------------------------------------------------

  String get homeEmptyTitle =>
      isEnglish ? 'No places available yet' : 'Belum ada tempat tersedia';
  String get homeEmptyMessage => isEnglish
      ? 'There are no business spaces open for rent right now. Check again later.'
      : 'Saat ini belum ada ruang usaha yang dibuka untuk disewa. Coba periksa lagi nanti.';
  String get homeNoMatchTitle =>
      isEnglish ? 'No places found' : 'Tempat tidak ditemukan';
  String homeNoMatchMessage(String keyword) => isEnglish
      ? 'No place matches "$keyword". Remove the keyword to see all places.'
      : 'Tidak ada tempat yang cocok dengan "$keyword". Hapus kata kunci untuk melihat semua tempat.';
  String get homeClearSearch =>
      isEnglish ? 'Clear search' : 'Hapus pencarian';
  String get homeLatestPlaces =>
      isEnglish ? 'Latest places' : 'Tempat terbaru';
  String get homePlacesForYou =>
      isEnglish ? 'Places for you' : 'Tempat untukmu';
  String get homeSeeAll => isEnglish ? 'See all' : 'Lihat semua';
  String get homeSearchHint => isEnglish
      ? 'Search places or districts'
      : 'Cari tempat atau kecamatan';
  String get homeSearchTooltip => isEnglish ? 'Search' : 'Cari';
  String get homeLoadFailedTitle =>
      isEnglish ? 'Failed to load places' : 'Gagal memuat tempat';
  String get homeLoadFailedMessage => isEnglish
      ? 'The connection to the server was lost. Check your internet and try again.'
      : 'Koneksi ke server terputus. Periksa internetmu lalu coba lagi.';

  // Katalog tempat
  String get catalogSearchHint => isEnglish
      ? 'Search places, districts, or locations...'
      : 'Cari tempat, kecamatan, atau lokasi...';
  String get catalogClear => isEnglish ? 'Clear' : 'Bersihkan';
  String get catalogAllCategories => isEnglish ? 'All Categories' : 'Semua Kategori';
  String get catalogChooseCategory => isEnglish ? 'Choose category' : 'Pilih kategori';
  String get catalogAll => isEnglish ? 'All' : 'Semua';
  String get catalogLoadFailedMessage => isEnglish
      ? 'Check your internet connection and try again.'
      : 'Periksa koneksi internet Anda lalu coba lagi.';
  String get catalogNoMatchMessage => isEnglish
      ? 'Try another keyword or remove the category filter. Maybe another space is a better fit.'
      : 'Coba kata kunci lain atau hapus filter kategori. Mungkin ada ruang lain yang lebih cocok.';

  // ---------------------------------------------------------------------------
  // Detail tempat
  // ---------------------------------------------------------------------------

  String get placeDetailTitle => isEnglish ? 'Place Details' : 'Detail Tempat';
  String get placeLoadFailed =>
      isEnglish ? 'Failed to load place details' : 'Gagal memuat detail tempat';
  String get placeUpdateFailed => isEnglish
      ? 'Failed to update place details.'
      : 'Gagal memperbarui detail tempat.';
  String get placeNotFoundMessage => isEnglish
      ? 'Place data is not available on the server.'
      : 'Data tempat tidak tersedia di server.';
  String get placeDescription => isEnglish ? 'Description' : 'Deskripsi';
  String get placeBookedSchedules =>
      isEnglish ? 'Booked Schedules' : 'Jadwal Sudah Dipesan';
  String get placeEnlargePhoto => isEnglish ? 'Enlarge photo' : 'Perbesar foto';
  String get placePhotoPrevious =>
      isEnglish ? 'Previous photo' : 'Foto sebelumnya';
  String get placePhotoNext => isEnglish ? 'Next photo' : 'Foto berikutnya';
  String get placeNoSchedule => isEnglish
      ? 'No schedule has been filled in. All dates are still available.'
      : 'Belum ada jadwal yang terisi. Semua tanggal masih tersedia.';
  String placeLastUpdated(String tanggal) =>
      isEnglish ? 'Last updated $tanggal' : 'Terakhir diperbarui $tanggal';
  String get placeOwner => isEnglish ? 'Place owner' : 'Pemilik tempat';
  String get placeRentalLoginRequired => isEnglish
      ? 'Log in as a tenant to rent this place.'
      : 'Masuk sebagai penyewa untuk menyewa tempat ini.';
  String get placeAlreadyBooked => isEnglish
      ? 'You already rent this place. See details in Booking history.'
      : 'Anda sudah menyewa tempat ini. Lihat detailnya di Riwayat.';
  String get placeRentThisPlace =>
      isEnglish ? 'Rent This Place' : 'Sewa Tempat Ini';

  // ---------------------------------------------------------------------------
  // Chat
  // ---------------------------------------------------------------------------

  String get chatTitle => 'Chat';
  String get chatLoadFailed => isEnglish ? 'Failed to load chat' : 'Gagal memuat chat';
  String get chatCheckConnection => isEnglish
      ? 'Check your connection and try again.'
      : 'Periksa koneksi lalu coba lagi.';
  String get chatEmptyTitle => isEnglish ? 'No chats yet' : 'Belum ada chat';
  String get chatEmptyMessage => isEnglish
      ? 'Start a booking to chat with tenants or owners.'
      : 'Mulai pemesanan untuk chat dengan penyewa/pemilik.';
  String get chatNoConversationOpen =>
      isEnglish ? 'No conversation open' : 'Belum ada percakapan dibuka';
  String get chatNoConversationOpenMessage => isEnglish
      ? 'Choose a chat from the list to read messages.'
      : 'Pilih chat di daftar untuk membaca pesan.';
  String get chatUser => isEnglish ? 'User' : 'Pengguna';
  String get chatStartConversation =>
      isEnglish ? 'Start conversation' : 'Mulai percakapan';
  String get chatHint => isEnglish ? 'Type a message...' : 'Tulis pesan...';
  String get chatMyName => isEnglish ? 'Me' : 'Saya';
  String get chatSendFailed =>
      isEnglish ? 'Failed to send message. Try again.' : 'Pesan gagal dikirim. Coba lagi.';
  String get chatBlockedByUser => isEnglish ? 'you are blocked' : 'anda di blokir';
  String get chatClearTitle => isEnglish ? 'Clear chat?' : 'Bersihkan chat?';
  String get chatClearContent => isEnglish
      ? 'All messages in this conversation will be cleared.'
      : 'Semua pesan di percakapan ini akan dibersihkan.';
  String get chatClearConfirm => isEnglish ? 'Yes, clear' : 'Iya, bersihkan';
  String get chatClearFailed =>
      isEnglish ? 'Failed to clear chat. Try again.' : 'Chat gagal dibersihkan. Coba lagi.';
  String get chatUnblockTitle =>
      isEnglish ? 'Unblock contact?' : 'Buka blokir?';
  String get chatBlockTitle => isEnglish ? 'Block contact?' : 'Blokir kontak?';
  String get chatUnblockContent => isEnglish
      ? 'This contact will be able to message you again.'
      : 'Kontak ini akan bisa mengirim chat kembali.';
  String get chatBlockContent => isEnglish
      ? 'This contact will not be able to message you.'
      : 'Kontak ini tidak akan bisa mengirim chat.';
  String get chatBlockToggleFailed => isEnglish
      ? 'Failed to change block status. Try again.'
      : 'Status blokir gagal diubah. Coba lagi.';
  String get chatMenu => isEnglish ? 'Conversation menu' : 'Menu percakapan';
  String get chatClear => isEnglish ? 'Clear chat' : 'Bersihkan chat';
  String get chatUnblock => isEnglish ? 'Unblock' : 'Buka blokir';
  String get chatBlock => isEnglish ? 'Block' : 'Blokir';
  String get chatPickAction =>
      isEnglish ? 'Choose message action' : 'Pilih aksi pesan';
  String get chatEditMessage => isEnglish ? 'Edit message' : 'Edit pesan';
  String get chatSave => isEnglish ? 'Save' : 'Simpan';
  String get chatDeleteMessage => isEnglish ? 'Delete message' : 'Hapus pesan';
  String get chatDelete => isEnglish ? 'Delete' : 'Hapus';
  String get chatEditFailed =>
      isEnglish ? 'Failed to edit message. Try again.' : 'Pesan gagal diedit. Coba lagi.';
  String get chatDeleteTitle => isEnglish ? 'Delete message?' : 'Hapus pesan?';
  String get chatDeleteContent => isEnglish
      ? 'This message will be deleted and no longer visible to the contact.'
      : 'Pesan ini akan dihapus dan tidak terlihat oleh kontak.';
  String get chatDeleteFailed =>
      isEnglish ? 'Failed to delete message. Try again.' : 'Pesan gagal dihapus. Coba lagi.';

  // ---------------------------------------------------------------------------
  // Notifikasi
  // ---------------------------------------------------------------------------

  String get notificationsTitle => isEnglish ? 'Notifications' : 'Notifikasi';
  String get notificationsDeleteAll => isEnglish ? 'Delete all' : 'Hapus semua';
  String get notificationsAllDeleted =>
      isEnglish ? 'All notifications deleted' : 'Semua notifikasi dihapus';
  String get notificationsLoadFailed =>
      isEnglish ? 'Failed to load notifications' : 'Gagal memuat notifikasi';
  String get notificationsEmptyTitle =>
      isEnglish ? 'No notifications yet' : 'Belum ada notifikasi';
  String get notificationsEmptyMessage => isEnglish
      ? 'Notifications will appear here when there is rental activity on your account.'
      : 'Notifikasi akan muncul di sini ketika ada aktivitas penyewaan terkait akun Anda.';
  String get notificationsLoadMore =>
      isEnglish ? 'Load More' : 'Muat Lebih Banyak';
  String get notificationsDeleteOne =>
      isEnglish ? 'Delete notification' : 'Hapus notifikasi';
  String get notificationsDeleted =>
      isEnglish ? 'Notification deleted' : 'Notifikasi dihapus';

  String get placeRoleUnknown =>
      isEnglish ? 'Unknown account role' : 'Role akun tidak dikenali';
  String get placeRoleUnknownMessage => isEnglish
      ? 'Please log out and log in again, or contact the administrator.'
      : 'Tolong keluar dan login kembali, atau hubungi administrator.';

  /// Nama bahasa untuk ditampilkan di kartu profil.
  String languageName(String code) {
    return code == 'en' ? 'English' : 'Indonesia';
  }
}

class _AppStringsDelegate extends LocalizationsDelegate<AppStrings> {
  const _AppStringsDelegate();

  @override
  bool isSupported(Locale locale) {
    return locale.languageCode == 'id' || locale.languageCode == 'en';
  }

  @override
  Future<AppStrings> load(Locale locale) {
    return SynchronousFuture(AppStrings(locale.languageCode));
  }

  @override
  bool shouldReload(_AppStringsDelegate old) => false;
}
