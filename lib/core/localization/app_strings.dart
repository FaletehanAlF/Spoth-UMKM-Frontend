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
  String get languageChanged => isEnglish
      ? 'Language changed to English.'
      : 'Bahasa diubah ke Indonesia.';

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
  String get chatBookingRequired => isEnglish
      ? 'Chat is available after you create a booking.'
      : 'Chat tersedia setelah kamu membuat pesanan.';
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

  // ---------------------------------------------------------------------------
  // Auth
  // ---------------------------------------------------------------------------

  String get authEmailRequired => isEnglish ? 'Email is required' : 'Email wajib diisi';
  String get authEmailInvalid =>
      isEnglish ? 'Invalid email format' : 'Format email tidak valid';
  String get authEmailMaxLength => isEnglish
      ? 'Email must be at most 150 characters'
      : 'Email maksimal 150 karakter';
  String get authPassword => isEnglish ? 'Password' : 'Password';
  String get authPasswordRequired =>
      isEnglish ? 'Password is required' : 'Password wajib diisi';
  String get authPasswordMin => isEnglish
      ? 'Password must be at least 8 characters'
      : 'Password minimal 8 karakter';
  String get authPasswordMax => isEnglish
      ? 'Password must be at most 72 characters'
      : 'Password maksimal 72 karakter';
  String get authPasswordHint =>
      isEnglish ? 'Enter password' : 'Masukkan password';
  String get authPasswordHintRegister =>
      isEnglish ? 'At least 8 characters' : 'Minimal 8 karakter';
  String get authNameMax => isEnglish
      ? 'Name must be at most 100 characters'
      : 'Nama maksimal 100 karakter';
  String get authNameHint =>
      isEnglish ? 'Example: Budi Santoso' : 'Contoh: Budi Santoso';
  String get authEmailHint => 'nama@email.com';
  String get authRememberMe => isEnglish ? 'Remember me' : 'Ingat saya';
  String get authLoginTitle =>
      isEnglish ? 'Welcome Back' : 'Selamat Datang Kembali';
  String get authLoginDescription => isEnglish
      ? 'Log in to continue to your SPOTH UMKM account.'
      : 'Masuk untuk melanjutkan ke akun SPOTH UMKM Anda.';
  String get authLoginLabel => isEnglish ? 'Log in' : 'Masuk';
  String get authNoAccount => isEnglish ? 'No account yet?' : 'Belum punya akun?';
  String get authRegister => isEnglish ? 'Register' : 'Daftar';
  String get authRegisterTitle => isEnglish ? 'Create Account' : 'Buat Akun Baru';
  String get authRegisterDescription => isEnglish
      ? 'Complete the data below to start using SPOTH UMKM.'
      : 'Lengkapi data di bawah untuk mulai menggunakan SPOTH UMKM.';
  String get authChooseRole => isEnglish ? 'Choose Role' : 'Pilih Peran';
  String get authRoleHost => isEnglish ? 'Owner' : 'Pemilik';
  String get authRoleTenant => isEnglish ? 'Tenant' : 'Penyewa';
  String get authRoleHostDescription => isEnglish
      ? 'For you who want to rent out your business space.'
      : 'Untuk kamu yang ingin menyewakan tempat usaha.';
  String get authRoleTenantDescription => isEnglish
      ? 'For you who are looking for business space.'
      : 'Untuk kamu yang mencari tempat usaha.';
  String get authRoleRequired =>
      isEnglish ? 'Choose one role' : 'Pilih salah satu peran';
  String get authRegisterSuccess => isEnglish
      ? 'Registration successful, please log in'
      : 'Registrasi berhasil, silakan login';
  String get authHasAccount =>
      isEnglish ? 'Already have an account?' : 'Sudah punya akun?';

  // ---------------------------------------------------------------------------
  // Onboarding
  // ---------------------------------------------------------------------------

  String get onboardingSkip => isEnglish ? 'Skip' : 'Lewati';
  String get onboardingNext => isEnglish ? 'Next' : 'Selanjutnya';
  String get onboardingStart => isEnglish ? 'Start' : 'Mulai';
  String get onboarding1Title => isEnglish
      ? 'Find the right business space for your needs.'
      : 'Temukan tempat usaha yang sesuai kebutuhan.';
  String get onboarding1Subtitle => isEnglish
      ? 'Explore various booth, terrace, and shop options for your business.'
      : 'Jelajahi berbagai pilihan lapak, teras, dan booth untuk usaha Anda.';
  String get onboarding2Title =>
      isEnglish ? 'Explore various business spaces.' : 'Jelajahi berbagai pilihan tempat usaha.';
  String get onboarding2Subtitle => isEnglish
      ? 'See complete details, photos, prices, and space availability.'
      : 'Lihat detail, foto, harga, dan ketersediaan tempat secara lengkap.';
  String get onboarding3Title => isEnglish
      ? 'Rent business spaces easily and practically.'
      : 'Sewa tempat usaha dengan mudah dan praktis.';
  String get onboarding3Subtitle => isEnglish
      ? 'Book and manage your business space rental directly from the app.'
      : 'Pesan dan kelola sewa tempat usaha Anda langsung dari aplikasi.';

  // ---------------------------------------------------------------------------
  // Beranda pemilik
  // ---------------------------------------------------------------------------

  String get homeRoleInvalid => isEnglish ? 'Unknown account role' : 'Role akun tidak dikenali';
  String get homeRoleInvalidMessage => isEnglish
      ? 'Your account has no valid role. Please log out and contact the administrator.'
      : 'Akun Anda tidak memiliki peran yang valid. Silakan keluar dan hubungi administrator.';

  // ---------------------------------------------------------------------------
  // Dashboard pemilik
  // ---------------------------------------------------------------------------

  String get dashboardLoadFailed =>
      isEnglish ? 'Failed to load summary' : 'Gagal memuat ringkasan';
  String get dashboardLoadFailedMessage => isEnglish
      ? 'The connection to the server was lost. Check your internet and try again.'
      : 'Koneksi ke server terputus. Periksa internetmu lalu coba lagi.';
  String get dashboardEmpty =>
      isEnglish ? 'No summary yet' : 'Belum ada ringkasan';
  String get dashboardEmptyMessage => isEnglish
      ? 'Add your first business space to start seeing a summary here.'
      : 'Tambahkan tempat usaha pertama untuk mulai melihat ringkasan di sini.';
  String get dashboardReload => isEnglish ? 'Reload' : 'Muat ulang';
  String get dashboardQuickActions => isEnglish ? 'Quick actions' : 'Aksi cepat';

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

const Map<String, String> _kamusInggris = {
  'Batal': 'Cancel',
  'Hapus': 'Delete',
  'Ubah': 'Edit',
  'Simpan': 'Save',
  'Tutup': 'Close',
  'Kembali': 'Back',
  'Reset': 'Reset',
  'Cari': 'Search',
  'Bersihkan': 'Clear',
  'Coba lagi': 'Try again',
  'Coba Lagi': 'Try Again',
  'Lihat semua': 'See all',
  'Lihat Detail': 'View Details',
  'Chat': 'Chat',
  'Profil': 'Profile',
  'Notifikasi': 'Notifications',
  'Riwayat': 'History',
  'Tempat': 'Place',
  'Tempat usaha': 'Business place',
  'Penyewa': 'Tenant',
  'Pemilik': 'Owner',
  'Pemilik tempat': 'Place owner',
  'Kelola Tempat': 'Manage Places',
  'Penyewaan': 'Rentals',
  'Pendapatan': 'Income',
  'Total Tempat': 'Total Places',
  'Status': 'Status',
  'Metode': 'Method',
  'Total': 'Total',
  'Periode': 'Period',
  'Lokasi': 'Location',
  'Durasi': 'Duration',
  'Tanggal': 'Date',
  'Biaya Admin': 'Admin Fee',
  'Biaya admin': 'Admin Fee',
  'Harga Sewa': 'Rent Price',
  'E-Pass': 'E-Pass',
  'Midtrans': 'Midtrans',
  'minggu': 'week',
  'mingguan': 'weekly',
  'bulan': 'month',
  'bulanan': 'monthly',
  'hari': 'day',
  'Hari ini': 'Today',
  'Kemarin': 'Yesterday',
  'foto': 'photos',
  'Lunas': 'Paid',
  'Disewa': 'Rented',
  'Menunggu Bayar': 'Awaiting Payment',
  'Menunggu bayar': 'Awaiting payment',
  'Dibatalkan': 'Cancelled',
  'Berhasil Disewa': 'Successfully Rented',
  'Menunggu pembayaran': 'Awaiting payment',
  'Pembayaran berhasil': 'Payment successful',
  'Pembayaran gagal': 'Payment failed',
  'Pembayaran kedaluwarsa': 'Payment expired',
  'Pembayaran dibatalkan': 'Payment cancelled',
  'Simulasi': 'Simulation',
  'Transfer Bank': 'Bank Transfer',
  'Kartu Kredit': 'Credit Card',
  'Gerai Retail': 'Retail Store',
  'Tunai': 'Cash',
  'Riwayat Penyewaan': 'Rental History',
  'Riwayat Saya': 'My History',
  'Gagal memuat riwayat': 'Failed to load history',
  'Periksa koneksi internet Anda lalu coba lagi.':
      'Check your internet connection and try again.',
  'Belum Ada Penyewaan Masuk': 'No Incoming Rentals',
  'Belum Ada Riwayat': 'No History Yet',
  'Penyewaan dari penyewa akan tampil di sini setelah lunas.':
      'Rentals from tenants will appear here once paid.',
  'Penyewaan yang sudah lunas akan tampil di sini.':
      'Paid rentals will appear here.',
  'Lihat Penyewaan Masuk': 'View Incoming Rentals',
  'Cari Tempat': 'Find Places',
  'Termasuk biaya admin ': 'Includes admin fee ',
  'Biaya admin platform ': 'Platform admin fee ',
  ' dipotong dari total pembayaran': ' deducted from the total payment',
  'Pendapatan pemilik ': 'Owner income ',
  'Gagal memuat pemesanan': 'Failed to load bookings',
  'Belum ada penyewaan': 'No rentals yet',
  'Penyewaan untuk tempat Anda akan tampil di sini.':
      'Rentals for your places will appear here.',
  'Pilih tempat di Beranda lalu tekan "Sewa Tempat Ini".':
      'Choose a place on Home, then tap "Rent This Place".',
  'Belum membayar. Ketuk kartu ini untuk membuka halaman pembayaran.':
      'Not paid yet. Tap this card to open the payment page.',
  'Pembayaran': 'Payment',
  'Gagal memuat data pembayaran': 'Failed to load payment data',
  'Gagal membuat transaksi pembayaran. Coba lagi.':
      'Failed to create payment transaction. Try again.',
  'Link pembayaran belum tersedia. Coba lagi sebentar.':
      'Payment link is not ready yet. Try again shortly.',
  'Link pembayaran tidak valid.': 'Invalid payment link.',
  'Halaman pembayaran tidak bisa dibuka. Periksa browser Anda.':
      'Could not open the payment page. Check your browser.',
  'Pembayaran berhasil. E-Pass Anda sudah terbit.':
      'Payment successful. Your E-Pass is ready.',
  'Pembayaran belum masuk. Selesaikan dulu di halaman Midtrans.':
      'Payment not received yet. Complete it on the Midtrans page first.',
  'Gagal memeriksa status pembayaran. Coba lagi.':
      'Failed to check payment status. Try again.',
  'Pemesanan tidak ditemukan': 'Booking not found',
  'Pemesanan yang dimaksud tidak tersedia.':
      'The requested booking is unavailable.',
  'Pemesanan sudah dibatalkan': 'Booking was cancelled',
  'Pemesanan ini tidak dapat dibayar lagi.':
      'This booking can no longer be paid.',
  'Metode Pembayaran': 'Payment Method',
  'Pembayaran diproses oleh Midtrans. Pilih QRIS, transfer '
      'bank, e-wallet, atau kartu di halaman pembayaran. '
      'Setelah selesai, kembali ke aplikasi untuk memeriksa status.':
      'Payments are processed by Midtrans. Choose QRIS, bank transfer, '
      'e-wallet, or card on the payment page. '
      'When done, return to the app to check the status.',
  'QRIS, transfer bank, e-wallet, kartu':
      'QRIS, bank transfer, e-wallet, card',
  'Transaksi sudah dibuat': 'Transaction created',
  'Selesaikan pembayaran, lalu tekan "Cek Status" agar E-Pass terbit.':
      'Complete the payment, then tap "Check Status" to issue your E-Pass.',
  'Batas akhir: ': 'Deadline: ',
  'Total Bayar': 'Total Payment',
  'Buka Halaman Pembayaran': 'Open Payment Page',
  'Cek Status Pembayaran': 'Check Payment Status',
  'Buat Ulang Pembayaran': 'Recreate Payment',
  'Bayar dengan Midtrans': 'Pay with Midtrans',
  'Ringkasan Pemesanan': 'Booking Summary',
  'Rincian': 'Details',
  'Salin kode booking': 'Copy booking code',
  'Kode booking disalin': 'Booking code copied',
  'Lihat E-Pass': 'View E-Pass',
  'Selesai': 'Done',
  'Kode booking Anda': 'Your booking code',
  'Pembayaran Berhasil': 'Payment Successful',
  'Gagal memuat data tempat': 'Failed to load place data',
  'Tanggal mulai wajib diisi': 'Start date is required',
  'Gunakan format 26/11/2026': 'Use the format 26/11/2026',
  'Tanggal mulai tidak boleh sebelum hari ini':
      'Start date cannot be before today',
  'Tanggal mulai maksimal 1 tahun ke depan':
      'Start date must be within 1 year',
  'Gagal memeriksa ketersediaan jadwal.':
      'Failed to check schedule availability.',
  'Gagal menghitung pratinjau biaya.': 'Failed to calculate price preview.',
  'Pilihan tanggal atau lama sewa berubah. Periksa ketersediaan lagi '
      'sebelum memesan.':
      'The date or rental length changed. Check availability again before booking.',
  'Gagal memeriksa ketersediaan jadwal. Coba lagi.':
      'Failed to check schedule availability. Try again.',
  'Tanggal yang dipilih tidak tersedia. Pilih tanggal atau lama sewa '
      'lain.':
      'The selected date is unavailable. Choose another date or rental length.',
  'Gagal membuat pemesanan. Jadwal mungkin sudah dipesan - coba cek lagi.':
      'Failed to create booking. The schedule may be taken - please check again.',
  'Lama Sewa': 'Rental Length',
  'Periode Sewa': 'Rental Period',
  'Waktu Sewa': 'Rental Time',
  'Detail Usaha': 'Business Details',
  'Tanggal Mulai': 'Start Date',
  'Contoh: 26/11/2026': 'Example: 26/11/2026',
  'Pilih dari kalender': 'Choose from calendar',
  'Tanggal Selesai': 'End Date',
  'Terisi otomatis': 'Filled automatically',
  'Jenis Usaha': 'Business Type',
  'Contoh: Warung Makan': 'Example: Food Stall',
  'Jenis usaha wajib diisi': 'Business type is required',
  'Jenis usaha minimal 3 karakter': 'Business type needs at least 3 characters',
  'Menghitung...': 'Calculating...',
  'Cek Pratinjau Biaya': 'Check Price Preview',
  'Tanggal Tidak Tersedia': 'Date Unavailable',
  'Buat Pemesanan': 'Create Booking',
  'Form Penyewaan': 'Rental Form',
  'Ini tempat Anda sendiri': 'This is your own place',
  'Hanya penyewa yang dapat memesan': 'Only tenants can book',
  'Anda tidak bisa menyewa tempat milik Anda sendiri.':
      'You cannot rent your own place.',
  'Fitur penyewaan tempat khusus untuk akun dengan role ':
      'Place rental is only available for accounts with the role ',
  'Memeriksa ketersediaan tanggal...': 'Checking date availability...',
  'Tanggal tersedia': 'Date available',
  'Tanggal tidak tersedia': 'Date unavailable',
  'Pilih tanggal atau lama sewa lain untuk melanjutkan.':
      'Choose another date or rental length to continue.',
  'Paket sewa': 'Rental package',
  'Foto tempat belum tersedia': 'No place photo available',
  'Jadwal tersedia': 'Schedule available',
  'Jadwal bentrok': 'Schedule conflict',
  'Sudah dipesan dan menunggu pembayaran':
      'Booked and awaiting payment',
  'Sudah dipesan dan lunas': 'Booked and paid',
  'Jadwal sudah dipesan': 'Schedule already booked',
  'Ada ': 'There are ',
  ' konflik jadwal pada rentang ini. Pilih tanggal atau lama sewa lain.':
      ' schedule conflicts in this range. Choose another date or rental length.',
  'Jadwal pada rentang ini tidak tersedia. Pilih tanggal '
      'atau lama sewa lain.':
      'This range is unavailable. Choose another date or rental length.',
  'Maksimal ': 'Maximum ',
  'Tambah Tempat': 'Add Place',
  'Foto Tempat': 'Place Photos',
  'Informasi Tempat': 'Place Information',
  'Kelola': 'Manage',
  'Khusus pemilik tempat': 'For place owners only',
  'Fitur tambah dan ubah tempat khusus akun dengan role ':
      'Adding and editing places is only available for accounts with the role ',
  'Periksa koneksi lalu coba lagi.': 'Check your connection and try again.',
  'Menyimpan...': 'Saving...',
  'Simpan Tempat': 'Save Place',
  'Tambah foto': 'Add photo',
  'Galeri': 'Gallery',
  'Kamera': 'Camera',
  'Ubah Tempat': 'Edit Place',
  'Lengkapi data yang ditandai merah.': 'Complete the highlighted fields.',
  'Lokasi saat ini ditambahkan.': 'Current location added.',
  'Koordinat dari alamat ditambahkan.': 'Coordinates from the address added.',
  'Alamat lengkap diisi di atas. Koordinat dipakai untuk peta.':
      'Fill in the full address above. Coordinates are used for the map.',
  'Mengambil lokasi...': 'Getting location...',
  'Gunakan lokasi saat ini': 'Use current location',
  'Cari koordinat dari alamat': 'Find coordinates from address',
  'Lokasi peta opsional. Isi alamat lengkap tetap wajib.':
      'Map location is optional. The full address is still required.',
  'Tap peta untuk memilih lokasi. Koordinat & alamat diisi otomatis.':
      'Tap the map to choose a location. Coordinates and address fill in automatically.',
  'BARU': 'NEW',
  'Nama Tempat': 'Place Name',
  'Nama tempat wajib diisi': 'Place name is required',
  'Nama tempat minimal 5 karakter': 'Place name needs at least 5 characters',
  'Kategori': 'Category',
  'Nama Kategori Baru': 'New Category Name',
  'Nama kategori lain wajib diisi': 'Other category name is required',
  'Nama kategori minimal 5 karakter':
      'Category name needs at least 5 characters',
  'Deskripsi': 'Description',
  'Deskripsi wajib diisi': 'Description is required',
  'Deskripsi minimal 30 karakter': 'Description needs at least 30 characters',
  'Kecamatan': 'District',
  'Alamat': 'Address',
  'Alamat wajib diisi': 'Address is required',
  'Alamat minimal 10 karakter': 'Address needs at least 10 characters',
  'Gagal memuat kategori.': 'Failed to load categories.',
  'Gagal memuat kategori': 'Failed to load categories',
  'Mingguan': 'Weekly',
  'Bulanan': 'Monthly',
  'Harga per minggu': 'Price per week',
  'Harga per bulan': 'Price per month',
  'Harga wajib diisi': 'Price is required',
  'Harga harus berupa angka': 'Price must be a number',
  'Respons daftar kategori tidak valid': 'Invalid category list response',
  'Aktifkan layanan lokasi (GPS) dulu.': 'Turn on location services (GPS) first.',
  'Izin lokasi ditolak. Isi alamat manual atau beri izin.':
      'Location permission denied. Fill the address manually or allow access.',
  'Gagal mengambil lokasi saat ini. Isi alamat manual.':
      'Failed to get current location. Fill the address manually.',
  'Isi alamat lengkap dulu.': 'Fill in the full address first.',
  'Koordinat tidak ditemukan untuk alamat ini.':
      'No coordinates found for this address.',
  'Koordinat tidak ditemukan. Cek alamat atau isi manual.':
      'No coordinates found. Check the address or enter it manually.',
  'foto.': 'photos.',
  'Izin kamera tidak diizinkan.': 'Camera permission denied.',
  'Ukuran foto maksimal ' : 'Maximum photo size ',
  'Format foto harus JPG, JPEG, PNG, atau WEBP.':
      'Photo format must be JPG, JPEG, PNG, or WEBP.',
  'Gagal memilih foto. Coba lagi.': 'Failed to pick photo. Try again.',
  'Sedang menyimpan.': 'Saving.',
  'Tambahkan minimal 1 foto tempat.': 'Add at least 1 place photo.',
  'Aktifkan minimal satu paket: mingguan atau bulanan.':
      'Enable at least one package: weekly or monthly.',
  'Harga paket mingguan tidak valid.': 'Invalid weekly package price.',
  'Harga paket bulanan tidak valid.': 'Invalid monthly package price.',
  'Kategori tempat wajib diisi.': 'Place category is required.',
  'Kategori maksimal 50 karakter.': 'Category maximum 50 characters.',
  'Sesi login berakhir. Masuk ulang.': 'Session expired. Please log in again.',
  'Gagal mengunggah foto. Periksa koneksi lalu coba lagi.':
      'Failed to upload photo. Check your connection and try again.',
  'Tempat berhasil diperbarui.': 'Place updated successfully.',
  'Tempat berhasil ditambahkan.': 'Place added successfully.',
  'Gagal menyimpan tempat. Coba lagi.': 'Failed to save place. Try again.',
  'Gagal memuat daftar tempat': 'Failed to load places',
  'Periksa koneksi internet Anda lalu tarik ke bawah untuk mencoba lagi.':
      'Check your internet connection, then pull down to try again.',
  'Cari nama atau kecamatan tempat...': 'Search place name or district...',
  'Tidak ada tempat yang cocok': 'No matching places',
  'Coba kata kunci lain.': 'Try another keyword.',
  'Belum ada tempat': 'No places yet',
  'Tambahkan tempat usaha pertama Anda dengan tombol "Tambah Tempat".':
      'Add your first business place with the "Add Place" button.',
  'Hapus tempat ini?': 'Delete this place?',
  'Tempat yang dihapus tidak dapat dikembalikan.':
      'A deleted place cannot be restored.',
  'Tempat berhasil dihapus': 'Place deleted',
  'Gagal menghapus tempat.': 'Failed to delete place.',
  'Aksi Tempat': 'Place Actions',
  'Ubah Data Tempat': 'Edit Place Details',
  'Ubah nama, harga, foto, dan keterangan tempat':
      'Edit the name, price, photos, and description',
  'Hapus Tempat': 'Delete Place',
  'Tempat yang dihapus tidak dapat dikembalikan':
      'A deleted place cannot be restored',
  'Sudah disewa': 'Rented',
  'Tempat sudah di sewa': 'Place is rented',
  'Halo, ': 'Hello, ',
  'Ringkasan Usaha': 'Business Summary',
  'Total dibayar tenant': 'Total paid by tenants',
  'Biaya admin platform': 'Platform admin fee',
  'Penyewaan Lunas': 'Paid Rentals',
  'Aksi cepat': 'Quick actions',
  'Tambah dan atur tempat usaha': 'Add and manage your business places',
  'Pantau status setiap sewa': 'Track the status of each rental',
  'Pemesanan Terbaru': 'Recent Bookings',
  'Gagal memuat pemesanan.': 'Failed to load bookings.',
  'Belum ada pemesanan masuk.': 'No incoming bookings yet.',
  'Belum ada pendapatan pada periode ini':
      'No income in this period',
  'Ketuk titik untuk melihat nilai bulan':
      'Tap a point to see the monthly value',
  'Statistik Pendapatan': 'Income Statistics',
  'Belum ada data bulanan': 'No monthly data yet',
  'Pendapatan bulan ': 'Income for ',
  'Sama dengan bulan lalu': 'Same as last month',
  'Naik bulan ini': 'Up this month',
  'Turun bulan ini': 'Down this month',
  'Naik': 'Up',
  'Turun': 'Down',
  'Terjadi kesalahan jaringan: ': 'Network error: ',
  'Terjadi kesalahan pada server': 'A server error occurred',
  'Permintaan melebihi batas waktu. Periksa koneksi internet Anda.':
      'Request timed out. Check your internet connection.',
  'Tidak dapat terhubung ke server. Periksa koneksi internet Anda.':
      'Cannot connect to the server. Check your internet connection.',
  'Gagal mengunggah gambar. Silakan coba lagi.':
      'Failed to upload image. Please try again.',
  'Pesan baru di Chat': 'New message in Chat',
  'Buka di Google Maps': 'Open in Google Maps',
  'Tidak bisa membuka Google Maps.': 'Could not open Google Maps.',
  'Sesi berakhir. Silakan masuk kembali.':
      'Session expired. Please log in again.',
  'Gagal memuat E-Pass': 'Failed to load E-Pass',
  'Tunjukkan kode ini di lokasi untuk verifikasi':
      'Show this code at the location for verification',
  'Jenis usaha': 'Business type',
  'Teks E-Pass': 'E-Pass text',
  'Bisa disalin atau dicetak': 'Can be copied or printed',
  'Ruang kecil,\nusaha besar.': 'Small space,\nbig business.',
  'SPOTH UMKM mempertemukan pemilik lapak, teras, dan booth '
      'dengan orang-orang yang siap memulai usahanya.':
      'SPOTH UMKM connects stall, terrace, and booth owners '
      'with people ready to start their business.',
  'Lapak usaha': 'Business stall',
  'Teras komersial': 'Commercial terrace',
  'Booth event': 'Event booth',
  '“Tumbuh bersama UMKM Indonesia”': '"Growing with Indonesian SMEs"',
  'Lapak Kuliner': 'Food Stall',
  'Bandung - 2 menit dari pasar': 'Bandung - 2 minutes from the market',
  'Rp200.000 / hari': 'Rp200,000 / day',
  'Tampilkan password': 'Show password',
  'Sembunyikan password': 'Hide password',
  'Terakhir diperbarui ': 'Last updated ',
  'Januari': 'January',
  'Februari': 'February',
  'Maret': 'March',
  'April': 'April',
  'Mei': 'May',
  'Juni': 'June',
  'Juli': 'July',
  'Agustus': 'August',
  'September': 'September',
  'Oktober': 'October',
  'November': 'November',
  'Desember': 'December',
};

final List<String> _kamusTerurut = _kamusInggris.keys.toList()
  ..sort((a, b) => b.length.compareTo(a.length));

String _bahasaAktif = 'id';

void aturBahasaTerjemahan(String kode) => _bahasaAktif = kode;

extension TeksAplikasi on String {
  String get tr {
    if (_bahasaAktif != 'en') return this;

    final persis = _kamusInggris[this];
    if (persis != null) return persis;

    var hasil = this;
    for (final kunci in _kamusTerurut) {
      if (hasil.contains(kunci)) {
        hasil = hasil.replaceAll(kunci, _kamusInggris[kunci]!);
      }
    }
    return hasil;
  }
}
