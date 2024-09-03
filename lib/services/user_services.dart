import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/services/auth_storage.dart';
import 'package:dio/dio.dart';
import 'package:get/get.dart';

class UserService {
  static const String baseUrl = 'http://195.35.20.1:8080/';

  static Future<String?> userSignIn(
    String pUsername,
    String pPassword,
    context,
  ) async {
    final dio = Dio();
    try {
      var data = {
        'username': pUsername,
        'password': pPassword,
      };

      final response = await dio.post(
        '$baseUrl/auth/jwt/create/',
        data: data,
      );

      if (response.statusCode == 200) {
        final String accessToken = response.data['access'];

        await storeToken(accessToken);

        return accessToken;
      } else {
        return null;
      }
    } on DioException {
      return null;
    } catch (e) {
      return null;
    }
    // return null;
  }
}
