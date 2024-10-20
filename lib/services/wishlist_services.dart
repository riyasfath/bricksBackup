import 'package:bricksnmix/services/auth_storage.dart';
import 'package:bricksnmix/utils/config.dart';
import 'package:bricksnmix/utils/constants.dart';
import 'package:bricksnmix/utils/helpers.dart';
import 'package:dio/dio.dart';

class WishlistServices {
  static String SERVER_URL = ApiConfig.baseUrl;

  static Future<String?> addToWishlist(int pProductId) async {
    try {
      final dio = Dio();
      final token = await getToken();

      if (token == null) {
        return 'No Token Found';
      }

      final options = Options(
        headers: {
          'Authorization': 'Token $token',
        },
      );

      var data = {
        'product_id': pProductId,
      };

      final response = await dio.post(
        ApiConstants.addToWishlistEndpoint,
        options: options,
        data: data,
      );

      if (response.statusCode == 201) {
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
