import 'package:flutter_dotenv/flutter_dotenv.dart';

class ApiConfig {
  static String baseUrl =
      dotenv.env['SERVER_URL'] ?? 'https://backend.bricksnmix.com';
  static const Map<String, String> countryBaseUrls = {
    'IN': 'https://india.api.com',
    'AE': 'https://uae.api.com',
    'US': 'https://us.api.com',
  };
  static String sellerUrl =
      dotenv.env['SELLER_URL'] ?? 'https://www.bricksnmix.com/seller';
}
