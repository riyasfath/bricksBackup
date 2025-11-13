import 'package:bricksnmix/domain/homeSubCategoryModel.dart';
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

  static Future<List<HomeSubcategoryModel>> fetchSubCategorywithCategoryId(
    int categoryId,
  ) async {
    Dio dio = Dio(BaseOptions(
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
    ));

    try {
      final response = await dio.get(
        ApiConstants.getSubCategoryWithCategoryId(categoryId),
      );

      if (response.statusCode == 200) {
        Map<String, dynamic> jsonData = response.data;
        List<dynamic> subCategoryJson = jsonData["Data"];

        if (jsonData["Status"] == "1") {
          List<HomeSubcategoryModel> categorySubCategoryList = subCategoryJson
              .map((json) => HomeSubcategoryModel.fromJson(json))
              .toList();
          return categorySubCategoryList;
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

  // static Future<List<ProductModel>> getSubCategoryProducts(
  //   int subCategoryId,
  //   authController,
  // ) async {
  //   final dioInstance = dio.Dio();
  //   final dio.Response response;

  //   if (authController.checkingIsLoggedIn.value) {
  //     final token = await getToken();

  //     if (token == null) {
  //       print("No token found for this user");
  //       return [];
  //     }

  //     final options = Options(
  //       headers: {
  //         'Authorization': 'JWT $token',
  //       },
  //     );

  //     response = await dioInstance.get(
  //       ApiConstants.getProductwithSubCategoryId(subCategoryId),
  //       options: options,
  //     );
  //   } else {
  //     final sessionId = await getStoredSessionId();

  //     if (sessionId == null) {
  //       print("No session ID found for this user");
  //       return [];
  //     }

  //     final options = Options(
  //       headers: {
  //         'Cookie': 'sessionid=$sessionId',
  //       },
  //     );

  //     response = await dioInstance.get(
  //       ApiConstants.getProductwithSubCategoryId(subCategoryId),
  //       options: options,
  //     );
  //   }

  //   if (response.statusCode == 200) {
  //     final jsonResponse = response.data;

  //     if (jsonResponse["Status"] == "1") {
  //       List<ProductModel> productsList = (jsonResponse["Data"] as List)
  //           .map((json) => ProductModel.fromJson(json))
  //           .toList();

  //       return productsList;
  //     } else {
  //       throw Exception('Error: ${jsonResponse["message"]}');
  //     }
  //   } else {
  //     throw Exception('Failed to load category');
  //   }
  // }

  // authcontroller removed
  static Future<List<ProductModel>> getSubCategoryProducts(
    int subCategoryId,
  ) async {
    try {
      final dioInstance = dio.Dio();

      final response = await dioInstance.get(
        ApiConstants.getProductwithSubCategoryId(subCategoryId),
      );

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
    } catch (e) {
      print("Error fetching products: $e");
      return [];
    }
  }

  static Future<List<ProductModel>> getSingleCategory(
    int categoryId,
    authController,
  ) async {
    final dioInstance = dio.Dio();
    final dio.Response response;

    if (authController.checkingIsLoggedIn.value) {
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
        ApiConstants.getProductByCategoryEndpoint(categoryId),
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
        ApiConstants.getProductByCategoryEndpoint(categoryId),
        options: options,
      );
    }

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

  // static Future<List<ProductModel>> getAllProducts(authController) async {
  //   final dioInstance = dio.Dio();
  //   final dio.Response response;

  //   if (authController.checkingIsLoggedIn.value) {
  //     final token = await getToken();

  //     if (token == null) {
  //       print("No token found for this user");
  //       return [];
  //     }

  //     final options = Options(
  //       headers: {
  //         'Authorization': 'JWT $token',
  //       },
  //     );

  //     response = await dioInstance.get(
  //       ApiConstants.getAllProductEndPoint,
  //       options: options,
  //     );
  //   } else {
  //     final sessionId = await getStoredSessionId();

  //     if (sessionId == null) {
  //       print("No session ID found for this user");
  //       return [];
  //     }

  //     final options = Options(
  //       headers: {
  //         'Cookie': 'sessionid=$sessionId',
  //       },
  //     );

  //     response = await dioInstance.get(
  //       ApiConstants.getAllProductEndPoint,
  //       options: options,
  //     );
  //   }

  //   if (response.statusCode == 200) {
  //     final jsonResponse = response.data;

  //     if (jsonResponse["Status"] == "1") {
  //       List<ProductModel> productsList = (jsonResponse["Data"] as List)
  //           .map((json) => ProductModel.fromJson(json))
  //           .toList();

  //       return productsList;
  //     } else {
  //       throw Exception('Error: ${jsonResponse["message"]}');
  //     }
  //   } else {
  //     throw Exception('Failed to load category');
  //   }
  // }

  static Future<List<ProductModel>> getAllProducts() async {
    final dioInstance = dio.Dio();
    final dio.Response response;
    final token = await getToken();

    if (token == null) {
      final sessionId = await getStoredSessionId();

      if (sessionId == null) {
        print("No session id found for this user");
        return [];
      }

      final options = Options(
        headers: {
          'Cookie': 'sessionid=$sessionId',
        },
      );

      response = await dioInstance.get(
        ApiConstants.getAllProductEndPoint,
        options: options,
      );
    } else {
      final options = Options(
        headers: {
          'Authorization': 'JWT $token',
        },
      );

      response = await dioInstance.get(
        ApiConstants.getAllProductEndPoint,
        options: options,
      );
    }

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

  // authcontroller removed
  static Future<List<ProductModel>> getCategoryProducts(int categoryId) async {
    try {
      final dioInstance = dio.Dio();

      final response = await dioInstance.get(
        ApiConstants.getProductwithCategoryId(categoryId),
      );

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
    } catch (e) {
      print("Error fetching products: $e");
      return [];
    }
  }
}
