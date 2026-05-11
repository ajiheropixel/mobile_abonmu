class AppColors {
  static const Color primary = Color(0xFFFF6B35);
  static const Color secondary = Color(0xFF4CAF50);
  static const Color warning = Color(0xFFFF9800);
  static const Color danger = Color(0xFFF44336);
  static const Color background = Color(0xFFF5F5F5);
  static const Color cardBackground = Colors.white;
  static const Color textPrimary = Color(0xFF333333);
  static const Color textSecondary = Color(0xFF666666);
  static const Color textLight = Color(0xFF999999);
}

class ApiConstants {
  // Ganti dengan IP Laragon Anda
  static const String baseUrl = 'http://192.168.1.100:8000/api/v1';
  static const int connectionTimeout = 30;
  static const int receiveTimeout = 30;
}

class AppStrings {
  static const String appName = 'Rumah Produksi Abon';
  static const String systemAdmin = 'Sistem Administrasi';
  static const String errorFetchData = 'Gagal memuat data';
  static const String errorConnection = 'Koneksi bermasalah';
  static const String emptyData = 'Belum ada data';
}
