import 'dart:io';
import 'package:bricksnmix/domain/SubCategoryModel.dart';
import 'package:bricksnmix/domain/categoryModel.dart';
import 'package:bricksnmix/domain/productModel.dart';
import 'package:bricksnmix/services/auth_storage.dart';
import 'package:bricksnmix/utils/helpers.dart';
import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import '../utils/constants.dart';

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
      ApiConstants.getCategoriesEndpoint,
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
      ApiConstants.getSubcategoriesEndpoint(categoryId),
      options: options,
    );

    if (response.statusCode == 200) {
      Map<String, dynamic> jsonData = response.data;
      List<dynamic> categoryJson = jsonData["Data"];

      if (jsonData["Status"] == "1") {
        List<CategoryModel> categoryList =
            categoryJson.map((json) => CategoryModel.fromJson(json)).toList();

        List<SubCategoryModel> allSubcategories = [];
        for (CategoryModel category in categoryList) {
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
        ApiConstants.updateProductStockEndpoint(pProdId),
        options: options,
        data: data,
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
        ApiConstants.sellerLogoutEndpoint,
        options: options,
      );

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
