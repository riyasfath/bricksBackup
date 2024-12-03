import 'package:bricksnmix/domain/homeSubCategoryModel.dart';
import 'package:bricksnmix/Controller/LoginController.dart';
import 'package:bricksnmix/domain/homecategoryModel.dart';
import 'package:bricksnmix/domain/productModel.dart';
import 'package:bricksnmix/services/auth_storage.dart';
import 'package:bricksnmix/utils/config.dart';
import 'package:bricksnmix/utils/constants.dart';
import 'package:dio/dio.dart';
import 'package:dio/dio.dart' as dio;

class CategoryService {
  static String SERVER_URL = ApiConfig.baseUrl;

  static Future<List<HomeCategoryModel>> fetchCategories() async {
    Dio dio = Dio(BaseOptions(
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
    ));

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

  static Future<List<HomeSubcategoryModel>> fetchSubCategories() async {
    Dio dio = Dio(BaseOptions(
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
    ));

    try {
      final response = await dio.get(
        ApiConstants.getAllSubCategoriesEndpoint,
      );

      if (response.statusCode == 200) {
        Map<String, dynamic> jsonData = response.data;
        List<dynamic> subCategoryJson = jsonData["Data"];

        if (jsonData["Status"] == "1") {
          List<HomeSubcategoryModel> subCategoryList = subCategoryJson
              .map((json) => HomeSubcategoryModel.fromJson(json))
              .toList();
          return subCategoryList;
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

  static Future<List<ProductModel>> getSingleCategory(int categoryId, loginController) async {
    final dio = Dio();
    final response =
        await dio.get(ApiConstants.getProductByCategoryEndpoint(categoryId));

    // Check if the user is logged in
    if (loginController.checkingIsLoggedIn.value) {
      // Retrieve the token
      final token = await getToken(); // Implement the getToken function

      if (token == null) {
        print("No token found for this user");
        return [];
      }

      // Set the authorization header with the token
      final options = Options(
        headers: {
          'Authorization':
              'Bearer $token', // Pass the token in the Authorization header
        },
      );

      response = await dioInstance.get(
        ApiConstants.getProductByCategoryEndpoint(categoryId),
        options: options,
      );
    } else {
      // For non-logged-in users, retrieve the session ID
      final sessionId =
          await getSessionId(); // Implement the getSessionId function

      if (sessionId == null) {
        print("No session ID found for this user");
        return [];
      }

      // Set the session ID in the headers
      final options = Options(
        headers: {
          'Cookie': 'sessionid=$sessionId', // Pass the session ID as a cookie
        },
      );

      response = await dioInstance.get(
        ApiConstants.getProductByCategoryEndpoint(categoryId),
        options: options,
      );
    }

    // Handle the API response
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

  static Future<List<ProductModel>> getSingleSubCategory(int categoryId) async {
    final dio = Dio();
    final response =
        await dio.get(ApiConstants.getProductBySubCategoryEndpoint(categoryId));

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
      throw Exception('Failed to load sub category');
    }
  }
}
