class Constants {
  // App Info
  static const String appName = 'Waktu Kita';
  static const String appVersion = '1.0.0';

  // API Constants
  static const String baseUrl = 'https://newsapi.org/v2';
  static const String apiKey = 'YOUR_API_KEY_HERE'; // Ganti dengan API key NewsAPI

  // Firestore Collections
  static const String usersCollection = 'users';
  static const String favoritesCollection = 'favorites';
  static const String newsCollection = 'news_cache';

  // Storage Keys
  static const String userKey = 'current_user';
  static const String isLoggedInKey = 'is_logged_in';
  static const String themeKey = 'theme_mode';
  static const String languageKey = 'language';

  // Categories
  static const List<String> categories = [
    'nasional',
    'global',
    'ekonomi',
    'teknologi',
    'politik',
    'olahraga',
    'hiburan',
    'kesehatan',
  ];

  // Indonesian Category Names
  static const Map<String, String> categoryNames = {
    'nasional': 'Nasional',
    'global': 'Global',
    'ekonomi': 'Ekonomi',
    'teknologi': 'Teknologi',
    'politik': 'Politik',
    'olahraga': 'Olahraga',
    'hiburan': 'Hiburan',
    'kesehatan': 'Kesehatan',
  };

  // Default Values
  static const String defaultUserImage = 'https://ui-avatars.com/api/?name=User&background=random';
  static const String defaultNewsImage = 'https://via.placeholder.com/300x200.png?text=Waktu+Kita';

  // Error Messages
  static const String networkError = 'Koneksi internet terputus';
  static const String serverError = 'Terjadi kesalahan pada server';
  static const String authError = 'Email atau password salah';
  static const String unknownError = 'Terjadi kesalahan yang tidak diketahui';

  // Success Messages
  static const String loginSuccess = 'Berhasil masuk';
  static const String registerSuccess = 'Berhasil mendaftar';
  static const String logoutSuccess = 'Berhasil keluar';
  static const String saveSuccess = 'Berhasil menyimpan';

  // UI Constants
  static const double defaultPadding = 16.0;
  static const double cardBorderRadius = 12.0;
  static const double buttonBorderRadius = 10.0;
  static const double appBarElevation = 0.5;
}