import 'dart:io';

class NetworkInfo {
  NetworkInfo._();

  /// True when the device can reach the internet.
  static Future<bool> isConnected() async {
    try {
      final result = await InternetAddress.lookup(
        'example.com',
      ).timeout(const Duration(seconds: 3));
      return result.isNotEmpty;
    } catch (_) {
      return false;
    }
  }
}
