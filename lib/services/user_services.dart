import 'package:bricksnmix/services/auth_storage.dart';
import 'package:dio/dio.dart';

class UserService {
  static const String baseUrl = 'https://5ed1-111-92-118-11.ngrok-free.app/';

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
  }

  static Future<String?> userSignup(
    String pUsername,
    String pEmail,
    String pPassword,
  ) async {
    final dio = Dio();
    try {
      var data = {
        'username': pUsername,
        'email': pEmail,
        'password': pPassword,
      };

      final response = await dio.post(
        '$baseUrl/auth/users/',
        data: data,
      );

      if (response.statusCode == 201) {
        return null;
      } else {
        return _formatErrorMessages(response.data);
      }
    } on DioException catch (e) {
      return _formatErrorMessages(e.response?.data);
    } catch (e) {
      return 'An unexpected error occurred';
    }
  }

  static String _formatErrorMessages(Map<String, dynamic>? errors) {
    if (errors == null) return 'An unknown error occurred';

    StringBuffer errorMessage = StringBuffer();

    errors.forEach((field, messages) {
      if (messages is List) {
        for (var message in messages) {
          errorMessage.writeln(message);
        }
      } else {
        errorMessage.writeln(messages);
      }
    });

    return errorMessage.toString().trim();
  }
}
