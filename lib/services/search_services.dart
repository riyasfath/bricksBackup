import 'package:bricksnmix/utils/constants.dart';
import 'package:dio/dio.dart';
import 'package:bricksnmix/domain/searchModel.dart';
import 'package:bricksnmix/utils/config.dart';
import 'package:bricksnmix/services/auth_storage.dart';

class SearchService {
  static String SERVER_URL = ApiConfig.baseUrl;

  static Future<List<SearchModel>> searchProducts(String query) async {
    final dio = Dio();
    final token = await getToken();

    if (token == null) {
      print('No token found');
      return [];
    }

    final options = Options(
      headers: {
        'Authorization': 'Token $token',
        'Content-Type': 'application/json',
      },
    );

    final data = {"search_word": query};

    try {
      final response = await dio.post(
        ApiConstants.searchProductsEndpoint,
        options: options,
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
}
