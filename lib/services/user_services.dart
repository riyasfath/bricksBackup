import 'package:bricksnmix/domain/loginModel.dart';
import 'package:bricksnmix/domain/userModel.dart';
import 'package:bricksnmix/services/auth_storage.dart';
import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class UserService {
  // static const String baseUrl = 'http://195.35.20.1:8000';
  static String SERVER_URL = dotenv.env['SERVER_URL']!;

  static Future<UserSignInResponse?> userSignIn(
    String pUsername,
    String pPassword,
    context,
  ) async {
    final dio = Dio();
    print(pUsername);
    print(pPassword);
    try {
      var data = {
        'username': pUsername,
        'password': pPassword,
      };

      final response = await dio.post(
        '$SERVER_URL/accounts/api/v2/login/',
        data: data,
      );

      print(response.data);

      if (response.statusCode == 200) {
        final data = response.data['Data'];
        final String accessToken = data['access'];
        final String username = data['user_name'];
        final String userType = data['user_type'];

        print(accessToken);

        await storeToken(accessToken);

        return UserSignInResponse(
          username: username,
          accessToken: accessToken,
          userType: userType,
        );
      } else {
        return null;
      }
    } on DioException {
      return null;
    } catch (e) {
      return null;
    }
  }

  static Future<String?> customerSignup(
    String pUsername,
    String pEmail,
    String pPassword,
    String pConfirmPassword,
  ) async {
    final dio = Dio();
    try {
      var data = {
        'username': pUsername,
        'email': pEmail,
        'password': pPassword,
        'confirm_password': pConfirmPassword,
      };

      final response = await dio.post(
        '$SERVER_URL/accounts/customer-signup/',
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

  static Future<String?> sellerSignup(
    String pUsername,
    String pEmail,
    String pPassword,
    String pConfirmPassword,
  ) async {
    final dio = Dio();
    try {
      var data = {
        'username': pUsername,
        'email': pEmail,
        'password': pPassword,
        'confirm_password': pConfirmPassword,
      };

      final response = await dio.post(
        '$SERVER_URL/accounts/seller-signup/',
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
        'Authorization': 'Token $token',
      },
    );

    final response = await dio.get(
      '$SERVER_URL/accounts/v2/profile-update/',
      options: options,
    );

    if (response.statusCode == 200) {
      Map<String, dynamic> jsonData = response.data;
      List<dynamic> userProfileJson = jsonData["Data"];

      if (jsonData["Status"] == "1") {
        userProfileJson = jsonData["Data"];
        List<UserModel> userList =
            userProfileJson.map((json) => UserModel.fromJson(json)).toList();

        return userList;
      } else {
        throw Exception('Error: ${jsonData["message"]}');
      }
    } else {
      throw Exception('Failed to load User Profile');
    }
  }

  static Future<String?> editUserProfile(
    String pPhoneNumber,
    String pAddress,
    String pPincode,
    String pCity,
    String pState,
    String pCountry,
  ) async {
    final dio = Dio();

    try {
      final token = await getToken();

      if (token == null) {
        print('No token found');
        return null;
      }

      final options = Options(
        headers: {
          'Authorization': 'Token $token',
        },
      );

      var data = {
        'phone': pPhoneNumber,
        'address': pAddress,
        'city': pCity,
        'post_code': pPincode,
        'country': pCountry,
        'state': pState,
      };

      final response = await dio.patch(
        '$SERVER_URL/accounts/v2/profile-update/',
        options: options,
        data: data,
      );

      if (response.statusCode == 200) {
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

  static Future<String?> logout() async {
    final dio = Dio();
    try {
      final token = await getToken();

      if (token == null) {
        print('No token found');
        return null;
      }

      final options = Options(
        headers: {
          'Authorization': 'Token $token',
        },
      );

      final response = await dio.post(
        '$SERVER_URL/accounts/api/v2/logout/',
        options: options,
      );

      if (response.statusCode == 200) {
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

  static Future<List<String>> getCategories() async {
    try {
      final response = await Dio().get('$SERVER_URL/accounts/get-categories/');
      return List<String>.from(response.data);
    } catch (e) {
      print(e);
      return [];
    }
  }

  static Future<List<String>> getSubcategories(String category) async {
    try {
      final response = await Dio().get('$SERVER_URL/accounts/subcategories/',
          queryParameters: {'category': category});
      return List<String>.from(response.data);
    } catch (e) {
      print(e);
      return [];
    }
  }
}
