import 'package:flutter_dotenv/flutter_dotenv.dart';

class ApiConfig {
  static String baseUrl =
      dotenv.env['BASE_URL'] ?? 'https://c967-111-92-96-106.ngrok-free.app';
}
