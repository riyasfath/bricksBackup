import 'package:flutter_dotenv/flutter_dotenv.dart';

class ApiConfig {
  static String baseUrl =
      dotenv.env['SERVER_URL'] ?? 'http://93.127.167.39:8000';
  static String sellerUrl =
      dotenv.env['SELLER_URL'] ?? 'https://www.bricksnmix.com/seller';
}
