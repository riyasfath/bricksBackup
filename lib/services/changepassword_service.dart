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
        ApiConstants.requestotpEndpoint,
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
}
