import 'package:flutter_dotenv/flutter_dotenv.dart';

class ApiConfig {
  static String baseUrl =
      dotenv.env['SERVER_URL'] ?? 'https://www.backend.bricksnmix.com';
  static String sellerUrl = dotenv.env['SELLER_URL'] ?? 'https://www.bricksnmix.com/seller/login';
}
