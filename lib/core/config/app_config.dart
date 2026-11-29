import 'package:flutter/foundation.dart' show kIsWeb;

class AppConfig {
  const AppConfig._();

  static const String appName = 'SPOTH UMKM';

  // IP laptop di jaringan Wi-Fi saat ini. Bisa diganti tanpa mengubah kode:
  // flutter run --dart-define=API_HOST=10.2.13.237
  static const String lanHost = String.fromEnvironment(
    'API_HOST',
    defaultValue: '10.50.199.81',
  );

  static const int port = 3004;

  // URL API penuh untuk server online (Railway/Vercel). Dipakai saat build APK:
  // flutter build apk --dart-define=API_URL=https://domain-backend/api
  static const String apiUrl = String.fromEnvironment('API_URL');

  static String get baseUrl {
    final onlineUrl = apiUrl.trim();
    if (onlineUrl.isNotEmpty) {
      return onlineUrl.endsWith('/')
          ? onlineUrl.substring(0, onlineUrl.length - 1)
          : onlineUrl;
    }
    if (kIsWeb) {
      return 'http://localhost:$port/api';
    }
    return 'http://$lanHost:$port/api';
  }
}
