import 'package:bricksnmix/Controller/auth_controllers/AccessController.dart';
import 'package:bricksnmix/Controller/auth_controllers/LoginController.dart';
import 'package:bricksnmix/domain/productModel.dart';
import 'package:bricksnmix/services/auth_storage.dart';
import 'package:bricksnmix/utils/constants.dart';
import 'package:dio/dio.dart';
import 'package:dio/dio.dart' as dio;
import 'package:dio/dio.dart';

class ProductService {
  
  static Future<List<ProductModel>> getProductsList(
    AccessController accessController,
  ) async {
    final dioInstance = dio.Dio();
    final dio.Response response;
    if (accessController.checkingIsLoggedIn.value) {
      final token = await getToken();

      if (token == null) {
        print("No token found for this user");
        return [];
      }

      final options = Options(
        headers: {
          'Authorization': 'JWT $token',
        },
      );

      response = await dioInstance.get(
        ApiConstants.getAllProductEndPoint,
        options: options,
      );
    } else {
      final sessionId = await getStoredSessionId();

      if (sessionId == null) {
        print("No session ID found for this user");
        return [];
      }

      final options = Options(
        headers: {
          'Cookie': 'sessionid=$sessionId',
        },
      );

      response = await dioInstance.get(
        ApiConstants.getAllProductEndPoint, // Use endpoint without productId
        options: options,
      );
    }

    // Handle API response
    if (response.statusCode == 200) {
      final jsonResponse = response.data;

      if (jsonResponse["Status"] == "1") {
        List<ProductModel> productsList = (jsonResponse["Data"] as List)
            .map((json) => ProductModel.fromJson(json))
            .toList();

        return productsList;
      } else {
        throw Exception('Error: ${jsonResponse["message"]}');
      }
    } else {
      throw Exception('Failed to load products');
    }
  }
}
