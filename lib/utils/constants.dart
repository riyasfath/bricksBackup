import 'package:flutter_dotenv/flutter_dotenv.dart';

class ApiConstants {
  static String SERVER_URL = dotenv.env['SERVER_URL']!;

  static String userSignInEndpoint = '$SERVER_URL/accounts/api/v2/login/';
  static String getSingleProductEndpoint = '$SERVER_URL/accounts/getProductDetails/';

}