import 'package:bricksnmix/services/auth_storage.dart';
import 'package:bricksnmix/utils/config.dart';
import 'package:bricksnmix/utils/constants.dart';
import 'package:bricksnmix/utils/helpers.dart';
import 'package:dio/dio.dart';

class ChangepasswordService {
  static String SERVER_URL = ApiConfig.baseUrl;
  static Future<String?> requestOtp() async {
    final dio = Dio();
    try {
      final token = await getToken();
      if (token == null) {
        print('No token found');
        return 'Token is missing';
      }

      final response = await dio.post(
        ApiConstants.changePasswordSendOtpEndpoint,
        options: Options(
          headers: {
            'Authorization': 'JWT $token',
          },
        ),
      );

      print("response.statusCode ${response.statusCode}");

      if (response.statusCode == 200) {
        return null;
      } else {
        return formatErrorMessages(response.data);
      }
    } on DioException catch (e) {
      return formatErrorMessages(e.response?.data);
    } catch (e) {
      return 'An unexpected error occurred';
    }
  }

  static Future<String?> verifyOtp(String otp) async {
    final dio = Dio();
    try {
      final token = await getToken();

      if (token == null) {
        print('No token found');
        return 'Token is missing';
      }

      var data = {'otp': otp};

      final options = Options(
        headers: {
          'Authorization': 'JWT $token',
        },
      );

      final response = await dio.post(
        ApiConstants.changePasswordVerifyOtpEndpoint,
        data: data,
        options: options,
      );

      print("response.statusCode ${response.statusCode}");

      if (response.statusCode == 200) {
        return null;
      } else {
        return "Error: ${formatErrorMessages(response.data)}";
      }
    } on DioException catch (e) {
      return formatErrorMessages(e.response?.data);
    } catch (e) {
      return 'An unexpected error occurred';
    }
  }

  static Future<String?> updatePassword(
    String newPassword,
    String confirmPassword,
    String otp,
  ) async {
    final dio = Dio();
    try {
      final token = await getToken();

      if (token == null) {
        print('No token found');
        return 'Token is missing';
      }

      var data = {
        'otp': otp,
        'password': newPassword,
        'confirm_password': confirmPassword,
      };

      final options = Options(
        headers: {
          'Authorization': 'JWT $token',
        },
      );

      final response = await dio.post(
        ApiConstants.changePasswordSetPasswordEndpoint,
        data: data,
        options: options,
      );

      if (response.statusCode == 200) {
        return null;
      } else {
        return formatErrorMessages(response.data);
      }
    } on DioException catch (e) {
      return formatErrorMessages(e.response?.data);
    } catch (e) {
      return 'An unexpected error occurred';
    }
  }
}
