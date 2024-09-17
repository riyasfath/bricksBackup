import 'package:bricksnmix/domain/SubCategoryModel.dart';
import 'package:bricksnmix/domain/categoryModel.dart';
import 'package:bricksnmix/domain/sellerProductModel.dart';
import 'package:bricksnmix/services/auth_storage.dart';
import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class SellerServices {
  static String SERVER_URL = dotenv.env['SERVER_URL']!;

  static Future<List<CategoryModel>> getCategories() async {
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
      '$SERVER_URL/accounts/categories/',
      options: options,
    );

    if (response.statusCode == 200) {
      Map<String, dynamic> jsonData = response.data;
      List<dynamic> categoryJson = jsonData["Data"];

      if (jsonData["Status"] == "1") {
        categoryJson = jsonData["Data"];

        List<CategoryModel> userList =
            categoryJson.map((json) => CategoryModel.fromJson(json)).toList();

        return userList;
      } else {
        throw Exception('Error: ${jsonData["message"]}');
      }
    } else {
      throw Exception('Failed to load Category List');
    }
  }

  // Get Subcategories service
  static Future<List<SubCategoryModel>> getSubcategories(int categoryId) async {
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
      '$SERVER_URL/accounts/categories/$categoryId/',
      options: options,
    );

    if (response.statusCode == 200) {
      Map<String, dynamic> jsonData = response.data;

      // The `Data` field is a list within the API response
      List<dynamic> categoryJson = jsonData["Data"];

      if (jsonData["Status"] == "1") {
        // Parse the category list
        List<CategoryModel> categoryList =
            categoryJson.map((json) => CategoryModel.fromJson(json)).toList();

        // Extract subcategories from all categories
        List<SubCategoryModel> allSubcategories = [];
        for (CategoryModel category in categoryList) {
          allSubcategories.addAll(category.subcategories);
        }

        return allSubcategories; // Return the subcategories
      } else {
        throw Exception('Error: ${jsonData["message"]}');
      }
    } else {
      throw Exception('Failed to load Subcategory List');
    }
  }

  // Fetch Products Service
  static Future<List<SellerProductModel>> getProducts() async {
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
      '$SERVER_URL/accounts/product/',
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
        'Authorization': 'Token $token',
      },
    );
    final response = await dio.get(
      '$SERVER_URL/accounts/product/',
      options: options,
    );

    if (response.statusCode == 200) {
      Map<String, dynamic> jsonData = response.data;
      List<dynamic> stockJson = jsonData["Data"];

      if (jsonData["Status"] == "1") {
        stockJson = jsonData["Data"];

        List<SellerProductModel> stockList =
            stockJson.map((json) => SellerProductModel.fromJson(json)).toList();

        return stockList;
      } else {
        throw Exception('Error: ${jsonData["message"]}');
      }
    } else {
      throw Exception('Failed to load Category List');
    }

    // return List<String>.from(response.data);
  }
  static Future<void> deleteProduct(int productId) async {
    final dio = Dio();
    final token = await getToken();

    if (token == null) {
      print('No token found');
      throw Exception('Authorization token not found');
    }

    final options = Options(
      headers: {
        'Authorization': 'Token $token',
      },
    );

    try {
      final response = await dio.delete(
        '$SERVER_URL/accounts/product/$productId/',
        options: options,
      );

      if (response.statusCode == 204) { // 204 indicates successful deletion
        print('Product deleted successfully');
      } else {
        throw Exception('Failed to delete the product');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

}
