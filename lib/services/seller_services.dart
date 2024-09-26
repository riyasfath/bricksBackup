import 'dart:io';
import 'package:bricksnmix/domain/SubCategoryModel.dart';
import 'package:bricksnmix/domain/categoryModel.dart';
import 'package:bricksnmix/domain/productModel.dart';
import 'package:bricksnmix/services/auth_storage.dart';
import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class SellerServices {
  static String SERVER_URL = dotenv.env['SERVER_URL']!;

//==================Categories ==========================//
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
        List<CategoryModel> categoryList =
            categoryJson.map((json) => CategoryModel.fromJson(json)).toList();
        return categoryList;
      } else {
        throw Exception('Error: ${jsonData["message"]}');
      }
    } else {
      throw Exception('Failed to load Category List');
    }
  }

// ===========Get Subcategories service (category ID is , subcategories optional)========//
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
      List<dynamic> categoryJson = jsonData["Data"];

      if (jsonData["Status"] == "1") {
        // Parse the category to extract subcategories (if available)
        List<CategoryModel> categoryList =
            categoryJson.map((json) => CategoryModel.fromJson(json)).toList();

        List<SubCategoryModel> allSubcategories = [];
        for (CategoryModel category in categoryList) {
          // Only add subcategories if they exist (subcategory optional)
          if (category.subcategories != null &&
              category.subcategories.isNotEmpty) {
            allSubcategories.addAll(category.subcategories);
          }
        }

        return allSubcategories;
      } else {
        throw Exception('Error: ${jsonData["message"]}');
      }
    } else {
      throw Exception('Failed to load Subcategory List');
    }
  }

// ========Upadate Stock=========//
  static Future<String?> updateProductStock(
    int pProdId,
    int pStockQty,
    bool pStockStatus,
  ) async {
    final dio = Dio();

    print("pStockStatus ==> $pStockStatus");

    try {
      final token = await getToken();

      if (token == null) {
        print('No token found');
        return null;
      }

      final options = Options(
        headers: {
          'Authorization': 'Token $token',
        },
      );

      var data = {
        'stock': pStockQty,
        'stock_status': pStockStatus,
      };

      final response = await dio.patch(
        '$SERVER_URL/accounts/product/$pProdId/',
        options: options,
        data: data,
      );

      if (response.statusCode == 200) {
        return null;
      } else {
        return _formatErrorMessages(response.data);
      }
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

// ============= Seller Logout ===============//
  static Future<String?> sellerlogout() async {
    final dio = Dio();
    try {
      final token = await getToken();

      if (token == null) {
        print('No token found');
        return null;
      }

      final options = Options(
        headers: {
          'Authorization': 'Token $token',
        },
      );

      final response = await dio.post(
        '$SERVER_URL/accounts/api/v2/logout/',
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
