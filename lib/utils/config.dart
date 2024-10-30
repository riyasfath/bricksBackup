import 'package:flutter_dotenv/flutter_dotenv.dart';

class ApiConfig {
  //static String baseUrl = dotenv.env['BASE_URL'] ?? 'http://195.35.20.1:8000';
  static String baseUrl =
      dotenv.env['BASE_URL'] ?? 'https://789b-111-92-96-106.ngrok-free.app';
}
