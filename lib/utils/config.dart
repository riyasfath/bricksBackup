import 'package:flutter_dotenv/flutter_dotenv.dart';

class ApiConfig {
  static String baseUrl =
      dotenv.env['BASE_URL'] ?? 'http://103.91.187.243:8000';
}
