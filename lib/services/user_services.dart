import 'package:bricksnmix/domain/userModel.dart';
import 'package:bricksnmix/services/auth_storage.dart';
import 'package:dio/dio.dart';

class UserService {
  static const String baseUrl = 'https://0376-111-92-96-30.ngrok-free.app/';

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

  static Future<List<UserModel>> getUserProfile() async {
    final dio = Dio();

    final token = await getToken();

    if (token == null) {
      print('No token found');
      return [];
    }

    final options = Options(
      headers: {
        'Authorization': 'Bearer $token',
      },
    );

    final response = await dio.get(
      '$baseUrl/accounts/getTrendingBrands/',
      options: options,
    );

    if (response.statusCode == 200) {

      Map<String, dynamic> jsonData = response.data;
      List<dynamic> userProfileJson = jsonData["Data"];

      if (jsonData["Status"] == "1") {
        userProfileJson = jsonData["Data"];
        List<UserModel> userList = userProfileJson
            .map((json) => UserModel.fromJson(json))
            .toList();

        return userList;
      } else {
        throw Exception('Error: ${jsonData["message"]}');
      }

      
    } else {
      throw Exception('Failed to load User Profile');
    }
  }
}
