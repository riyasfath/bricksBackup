import 'package:bricksnmix/domain/homecategoryModel.dart';
import 'package:bricksnmix/domain/productModel.dart';
import 'package:bricksnmix/services/auth_storage.dart';
import 'package:bricksnmix/utils/config.dart';
import 'package:bricksnmix/utils/constants.dart';
import 'package:dio/dio.dart';

class CategoryService {
  static String SERVER_URL = ApiConfig.baseUrl;

  static Future<List<HomeCategoryModel>> fetchCategories() async {
    final dio = Dio();

    try {
      final response = await dio.get(
        ApiConstants.getCategoriesbottomEndpoint,
      );

      if (response.statusCode == 200) {
        Map<String, dynamic> jsonData = response.data;
        List<dynamic> categoryJson = jsonData["Data"];

        if (jsonData["Status"] == "1") {
          List<HomeCategoryModel> categoryList = categoryJson
              .map((json) => HomeCategoryModel.fromJson(json))
              .toList();
          return categoryList;
        } else {
          throw Exception('Error: ${jsonData["message"]}');
        }
      } else {
        throw Exception('Failed to load Category List');
      }
    } catch (e) {
      throw Exception('Error occurred: $e');
    }
  }

// Get Single Category Product
  static Future<List<ProductModel>> getSingleCategory(int categoryId) async {
    final dio = Dio();
    final response =
        await dio.get(ApiConstants.getProductByCategoryEndpoint(categoryId));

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
      throw Exception('Failed to load category');
    }
  }
}
