class AppConstants {
  AppConstants._();

  static const String appName = 'My App';

  static const int connectionTimeout = 30000;
  static const int receiveTimeout = 30000;

  /// The mock API waits this long, so the loading skeleton is easy to see.
  static const Duration mockLoadDelay = Duration(seconds: 5);
  static const Duration mockSaveDelay = Duration(milliseconds: 500);

  static const int maxNameLength = 100;
  static const int maxPasswordLength = 50;
}