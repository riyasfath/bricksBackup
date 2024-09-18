import 'dart:io';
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

// Get Subcategories service (category ID is , subcategories optional)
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

  // Get Seller Products Using GET
  static Future<List<SellerProductModel>> getSellerProduct() async {
    final dio = Dio();
    final token = await getToken(); // Fetch token

    if (token == null) {
      print('No token found');
      return [];
    }

    // Options with Authorization header
    final options = Options(
      headers: {
        'Authorization': 'Token $token',
      },
    );

    try {
      // Sending GET request to fetch seller products
      final response = await dio.get(
        '$SERVER_URL/accounts/product/',
        options: options,
      );

      // Handling response
      if (response.statusCode == 200) {
        Map<String, dynamic> jsonData = response.data;
        List<dynamic> stockJson = jsonData["Data"];

        if (jsonData["Status"] == "1") {
          // Mapping JSON data to the SellerProductModel list
          List<SellerProductModel> stockList = stockJson
              .map((json) => SellerProductModel.fromJson(json))
              .toList();
          return stockList;
        } else {
          throw Exception('Error: ${jsonData["message"]}');
        }
      } else {
        throw Exception('Failed to load Product List');
      }
    } catch (e) {
      print('Error fetching seller products: $e');
      return [];
    }
  }

  // Add Product Using Post
  static Future<String?> addProduct(
    String name,
    String description,
    String price,
    String categoryId,
    String subcategoryId,
    String noOfUnits,
    String minimumQuantity,
    String deliveryCharge,
    List<File> images,
  ) async {
    final dio = Dio();
    final token = await getToken(); // Fetch token

    if (token == null) {
      return 'No token found';
    }

    // Options with Authorization header
    final options = Options(
      headers: {
        'Authorization': 'Token $token',
      },
    );

    // Preparing FormData for the request
    final formData = FormData.fromMap({
      'name': name,
      'description': description,
      'price': price,
      'category_id': categoryId,
      'subcategory_id': subcategoryId,
      'no_of_units': noOfUnits,
      'minimum_quantity': minimumQuantity,
      'delivery_charge': deliveryCharge,
      'images': images.map((image) {
        return MultipartFile.fromFileSync(image.path);
      }).toList(),
    });

    try {
      // Sending POST request to create a product
      final response = await dio.post(
        '$SERVER_URL/accounts/product/',
        data: formData,
        options: options,
      );

      // Handling response
      if (response.statusCode == 201) {
        return null; // Success
      } else {
        return _formatErrorMessages(response.data); // Handle server errors
      }
    } on DioException catch (e) {
      // Handling Dio-specific errors
      return _formatErrorMessages(e.response?.data);
    } catch (e) {
      // Handling unexpected errors
      return 'An unexpected error occurred';
    }
  }

// Helper function to format error messages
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
