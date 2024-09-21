import 'package:bricksnmix/domain/cartmodel.dart';
import 'package:bricksnmix/services/auth_storage.dart';
import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class CartServices {
  static String SERVER_URL = dotenv.env['SERVER_URL']!;

  static Future<List<CartModel>> getCart() async {
    final dio = Dio();
    final response = await dio.get('$SERVER_URL/accounts/cart/');

    if (response.statusCode == 200) {
      final jsonResponse = response.data;

      if (jsonResponse["Status"] == "1") {
        List<CartModel> cartList = (jsonResponse["Data"] as List)
            .map((json) => CartModel.fromJson(json))
            .toList();

        return cartList;
      } else {
        throw Exception('Error: ${jsonResponse["message"]}');
      }
    } else {
      throw Exception('Failed to load cart items');
    }
  }

  static Future<String?> addToCart(int pProductId) async {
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
        '$SERVER_URL/accounts/cart/',
        options: options,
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
