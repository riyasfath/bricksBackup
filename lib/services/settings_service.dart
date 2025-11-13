import 'package:bricksnmix/services/auth_storage.dart';
import 'package:bricksnmix/utils/constants.dart';
import 'package:bricksnmix/utils/helpers.dart';
import 'package:dio/dio.dart';

class SettingsService {
  static Future<String?> deleteAccount(
    String reason,
  ) async {
    try {
      final dio = Dio();
      final token = await getToken();

      if (token == null) {
        return 'No Token Found';
      }

      final options = Options(
        headers: {
          'Authorization': 'JWT $token',
        },
      );

      print(reason);

      var data = {
        'reason': reason,
      };

      print("----------------- 384u384u384u83u483u483 >>>>>>>>>>>>>>>>>>>");

      final response = await dio.post(
        ApiConstants.deleteAccountEndpoint,
        options: options,
        data: data,
      );

      print("response.status code ==> ${response.statusCode}");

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
