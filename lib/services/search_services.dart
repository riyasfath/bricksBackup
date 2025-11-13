import 'package:bricksnmix/domain/offerProductSearchModel.dart';
import 'package:bricksnmix/utils/constants.dart';
import 'package:dio/dio.dart';
import 'package:bricksnmix/domain/searchModel.dart';
import 'package:bricksnmix/utils/config.dart';

class SearchService {
  static String SERVER_URL = ApiConfig.baseUrl;

  static Future<List<SearchModel>> searchProducts(String query) async {
    final dio = Dio();

    final data = {"search_word": query};

    try {
      final response = await dio.post(
        ApiConstants.searchProductsEndpoint,
        data: data,
      );

      if (response.statusCode == 200) {
        Map<String, dynamic> jsonData = response.data;
        List<dynamic> productJson = jsonData["Data"];

        if (jsonData["Status"] == "1") {
          return productJson.map((json) => SearchModel.fromJson(json)).toList();
        } else {
          throw Exception('Error: ${jsonData["message"]}');
        }
      } else {
        throw Exception('Failed to load product search results');
      }
    } catch (e) {
      throw Exception('Error fetching search results: $e');
    }
  }

// category - CategoryModel
  static Future<List<SearchModel>> searchCategories(String query) async {
    final dio = Dio();

    final data = {"search_word": query};

    try {
      final response = await dio.post(
        ApiConstants.searchCategoriesEndpoint,
        data: data,
      );

      if (response.statusCode == 200) {
        Map<String, dynamic> jsonData = response.data;
        List<dynamic> categoryJson = jsonData["Data"];

        if (jsonData["Status"] == "1") {
          return categoryJson
              .map((json) => SearchModel.fromJson(json))
              .toList();
        } else {
          throw Exception('Error: ${jsonData["message"]}');
        }
      } else {
        throw Exception('Failed to load category search results');
      }
    } catch (e) {
      throw Exception('Error fetching search results: $e');
    }
  }

// category - ShoppingModel
  static Future<List<SearchModel>> searchShoppingCategories(
      String query) async {
    final dio = Dio();

    final data = {"search_word": query};

    try {
      final response = await dio.post(
        ApiConstants.searchShoppingCategoriesEndpoint,
        data: data,
      );

      if (response.statusCode == 200) {
        Map<String, dynamic> jsonData = response.data;
        List<dynamic> categoryJson = jsonData["Data"];

        if (jsonData["Status"] == "1") {
          return categoryJson
              .map((json) => SearchModel.fromJson(json))
              .toList();
        } else {
          throw Exception('Error: ${jsonData["message"]}');
        }
      } else {
        throw Exception('Failed to load category search results');
      }
    } catch (e) {
      throw Exception('Error fetching search results: $e');
    }
  }

  static Future<List<OfferProductSearchModel>> searchOfferProduct(
      String query) async {
    final dio = Dio();

    final data = {"search_word": query};

    try {
      final response = await dio.post(
        ApiConstants.searchOfferProductEndpoint,
        data: data,
      );

      if (response.statusCode == 200) {
        Map<String, dynamic> jsonData = response.data;
        List<dynamic> offerProductJson = jsonData["data"];

        if (jsonData["Status"] == "1") {
          return offerProductJson
              .map((json) => OfferProductSearchModel.fromJson(json))
              .toList();
        } else {
          throw Exception('Error: ${jsonData["message"]}');
        }
      } else {
        throw Exception('Failed to load Offer search results');
      }
    } catch (e) {
      throw Exception('Error fetching search results: $e');
    }
  }
}
