import 'package:bricksnmix/domain/cartModel.dart';
import 'package:bricksnmix/services/auth_storage.dart';
import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import '../utils/constants.dart';


class CartServices {
  static String SERVER_URL = dotenv.env['SERVER_URL']!;


  static Future<List<CartModel>> getCart() async {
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
      ApiConstants.getCartEndpoint,
      options: options,
    );

    if (response.statusCode == 200) {
      Map<String, dynamic> jsonData = response.data;
      List<dynamic> cartJson = jsonData["items"];

      if (jsonData["Status"] == "1") {
        List<CartModel> cartList =
        cartJson.map((json) => CartModel.fromJson(json)).toList();

        return cartList;
      } else {
        throw Exception('Error: ${jsonData["message"]}');
      }
    } else {
      throw Exception('Failed to load cart items');
    }
  }

  // Add a product to the cart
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
        ApiConstants.addToCartEndpoint,
        options: options,
        data: data,
      );

      if (response.statusCode == 201) {
        return null; // Item added successfully
      } else {
        return _formatErrorMessages(response.data);
      }
    } on DioException catch (e) {
      return _formatErrorMessages(e.response?.data);
    } catch (e) {
      return 'An unexpected error occurred';
    }
  }

  // Delete a product from the cart
  static Future<String?> deleteFromCart(int pProductId) async {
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

      final response = await dio.delete(
        ApiConstants.deleteFromCartEndpoint,
        options: options,
        data: data,
      );

      if (response.statusCode == 200) {
        return null; // Item deleted successfully
      } else {
        return _formatErrorMessages(response.data);
      }
    } on DioException catch (e) {
      return _formatErrorMessages(e.response?.data);
    } catch (e) {
      return 'An unexpected error occurred';
    }
  }

  // Format error messages for better display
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
