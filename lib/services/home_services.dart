import 'package:bricksnmix/domain/productModel.dart';
import 'package:dio/dio.dart';

class HomeServices {
  static const String baseUrl = 'https://2d79-111-92-96-30.ngrok-free.app/';

  static Future<List<ProductModel>> getTrendingProducts() async {
    final dio = Dio();
    final response = await dio.get('$baseUrl/accounts/trending-products/');

    if (response.statusCode == 200) {
      Map<String, dynamic> jsonData = response.data;
      List<dynamic> trendingBrandsJson = jsonData["Data"];

      if (jsonData["Status"] == "1") {
        trendingBrandsJson = jsonData["Data"];

        List<ProductModel> productsList = trendingBrandsJson
            .map((json) => ProductModel.fromJson(json))
            .toList();

        return productsList;
      } else {
        throw Exception('Error: ${jsonData["message"]}');
      }
    } else {
      throw Exception('Failed to load products');
    }
  }

  static Future<List<ProductModel>> getSingleProduct(int productId) async {
    final dio = Dio();
    final response =
        await dio.get('$baseUrl/accounts/getProductDetails/$productId');

    if (response.statusCode == 200) {
      Map<String, dynamic> jsonData = response.data;
      List<dynamic> singleProductJson = jsonData["Data"];

      if (jsonData["Status"] == "1") {
        singleProductJson = jsonData["Data"];

        List<ProductModel> productsList = singleProductJson
            .map((json) => ProductModel.fromJson(json))
            .toList();

        return productsList;
      } else {
        throw Exception('Error: ${jsonData["message"]}');
      }
    } else {
      throw Exception('Failed to load products');
    }
  }

  static Future<List<ProductModel>> getFastMovingProducts() async {
    final dio = Dio();
    final response = await dio.get('$baseUrl/accounts/fast-moving-products/');

    if (response.statusCode == 200) {
      Map<String, dynamic> jsonData = response.data;
      List<dynamic> fastMovingProductJson = jsonData["Data"];

      if (jsonData["Status"] == "1") {
        fastMovingProductJson = jsonData["Data"];

        List<ProductModel> fastMovingProductList = fastMovingProductJson
            .map((json) => ProductModel.fromJson(json))
            .toList();

        return fastMovingProductList;
      } else {
        throw Exception('Error: ${jsonData["message"]}');
      }
    } else {
      throw Exception('Failed to load products');
    }
  }
}
