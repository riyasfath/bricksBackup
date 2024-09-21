import 'package:bricksnmix/domain/cartmodel.dart';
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
}
