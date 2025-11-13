import 'dart:io';
import 'package:bricksnmix/domain/sellerProductModel.dart';
import 'package:bricksnmix/services/auth_storage.dart';
import 'package:bricksnmix/utils/config.dart';
import 'package:bricksnmix/utils/helpers.dart';
import 'package:dio/dio.dart';
import '../utils/constants.dart';

class SellerProductServices {
  static String SERVER_URL = ApiConfig.baseUrl;

  static Future<List<SellerProductModel>> getProducts() async {
    final dio = Dio();
    final token = await getToken();

    if (token == null) {
      print('No token found');
      return [];
    }

    final options = Options(
      headers: {
        'Authorization': 'JWT $token',
      },
    );
    final response = await dio.get(
      ApiConstants.getProductsEndpoint,
      options: options,
    );

    if (response.statusCode == 200) {
      Map<String, dynamic> jsonData = response.data;
      List<dynamic> productJson = jsonData["Data"];

      if (jsonData["Status"] == "1") {
        List<SellerProductModel> productList = productJson
            .map((json) => SellerProductModel.fromJson(json))
            .toList();
        return productList;
      } else {
        throw Exception('Error: ${jsonData["message"]}');
      }
    } else {
      throw Exception('Failed to load Product List');
    }
  }

  static Future<List<SellerProductModel>> getSellerProduct() async {
    final dio = Dio();
    final token = await getToken();

    if (token == null) {
      print('No token found');
      return [];
    }

    final options = Options(
      headers: {
        'Authorization': 'JWT $token',
      },
    );
    final response = await dio.get(
      ApiConstants.getProductsEndpoint,
      options: options,
    );

    if (response.statusCode == 200) {
      Map<String, dynamic> jsonData = response.data;
      List<dynamic> stockJson = jsonData["Data"];

      if (jsonData["Status"] == "1") {
        List<SellerProductModel> stockList =
            stockJson.map((json) => SellerProductModel.fromJson(json)).toList();

        return stockList;
      } else {
        throw Exception('Error: ${jsonData["message"]}');
      }
    } else {
      throw Exception('Failed to load Product List');
    }
  }

  static Future<String?> deleteProductById(int productId) async {
    final dio = Dio();
    final token = await getToken();

    if (token == null) {
      print('No token found');
      throw Exception('Authorization token not found');
    }

    final options = Options(
      headers: {
        'Authorization': 'JWT $token',
      },
    );

    try {
      final response = await dio.delete(
        ApiConstants.deleteProductByIdEndpoint(productId),
        options: options,
      );

      if (response.statusCode == 200) {
        return null;
      } else {
        return formatErrorMessages(response.data);
      }
    } catch (e) {
      return 'An unexpected error occurred';
    }
  }

  static Future<String?> addProduct(
    String name,
    String description,
    int actualPrice,
    int price,
    int categoryId,
    int subcategoryId,
    int noOfUnits,
    int minimumQuantity,
    int deliveryCharge,
    List<File> images,
  ) async {
    print("----------- api called -------------+++");
    final dio = Dio();
    final token = await getToken();

    if (token == null) {
      return 'No token found';
    }

    final options = Options(
      headers: {
        'Authorization': 'JWT $token',
      },
    );

    final formData = FormData.fromMap({
      'name': name,
      'description': description,
      "actual_price": actualPrice,
      'price': price,
      'category': categoryId,
      'subcategory': subcategoryId,
      'stock': noOfUnits,
      'min_order_quantity': minimumQuantity,
      'delivery_charge': deliveryCharge,
      'images': images.map((image) {
        return MultipartFile.fromFileSync(image.path,
            filename: image.path.split('/').last);
      }).toList(),
    });

    try {
      final response = await dio.post(
        ApiConstants.addProductEndpoint,
        data: formData,
        options: options,
      );

      print("----------response -------------");
      print(response.statusCode);
      print(response.data);

      if (response.statusCode == 201) {
        return null; // Success
      } else {
        return formatErrorMessages(response.data);
      }
    } on DioException catch (e) {
      return formatErrorMessages(e.response?.data);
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

  static Future<List<SellerProductModel>> getSingleProductDetails(
      int productId) async {
    final dio = Dio();
    final response =
        await dio.get('$SERVER_URL/accounts/getProductDetails/$productId');

    if (response.statusCode == 200) {
      final jsonResponse = response.data;

      if (jsonResponse["Status"] == "1") {
        List<SellerProductModel> productsList = (jsonResponse["Data"] as List)
            .map((json) => SellerProductModel.fromJson(json))
            .toList();

        return productsList;
      } else {
        throw Exception('Error: ${jsonResponse["message"]}');
      }
    } else {
      throw Exception('Failed to load products');
    }
  }

  static Future<String?> updateProduct(
    int productId,
    String name,
    String description,
    int actualPrice,
    int price,
    int categoryId,
    int subcategoryId,
    int noOfUnits,
    int minimumQuantity,
    int deliveryCharge,
    List<File> images,
  ) async {
    final dio = Dio();
    final token = await getToken();

    if (token == null) {
      return 'No token found';
    }

    final options = Options(
      headers: {
        'Authorization': 'JWT $token',
      },
    );

    final formData = FormData.fromMap({
      'name': name,
      'description': description,
      "actual_price": actualPrice,
      'price': price,
      'category': categoryId,
      'subcategory': subcategoryId,
      'stock': noOfUnits,
      'min_order_quantity': minimumQuantity,
      'delivery_charge': deliveryCharge,
      'images': images.map((image) {
        return MultipartFile.fromFileSync(
          image.path,
          filename: image.path.split('/').last,
        );
      }).toList(),
    });

    try {
      final response = await dio.patch(
        '$SERVER_URL/accounts/product/$productId/',
        data: formData,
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
}
