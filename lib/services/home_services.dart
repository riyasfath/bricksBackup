import 'dart:convert';

import 'package:bricksnmix/domain/bannerModel.dart';
import 'package:bricksnmix/domain/productModel.dart';
import 'package:bricksnmix/domain/trendingBrandModel.dart';
import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import '../domain/cartmodel.dart';

class HomeServices {
  static String SERVER_URL = dotenv.env['SERVER_URL']!;

  static Future<List<ProductModel>> getTrendingProducts() async {
    final dio = Dio();
    final response = await dio.get('$SERVER_URL/accounts/trending-products/');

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

  static Future<List<ProductModel>> getSingleProduct(int productId) async {
    final dio = Dio();
    final response =
        await dio.get('$SERVER_URL/accounts/getProductDetails/$productId');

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

  static Future<List<ProductModel>> getFastMovingProducts() async {
    final dio = Dio();
    final response =
        await dio.get('$SERVER_URL/accounts/fast-moving-products/');

    if (response.statusCode == 200) {
      final jsonResponse = response.data;

      if (jsonResponse["Status"] == "1") {
        List<ProductModel> fastMovingProductList =
            (jsonResponse["Data"] as List)
                .map((json) => ProductModel.fromJson(json))
                .toList();

        return fastMovingProductList;
      } else {
        throw Exception('Error: ${jsonResponse["message"]}');
      }
    } else {
      throw Exception('Failed to load products');
    }
  }

  static Future<List<ProductModel>> getOfferProducts() async {
    final dio = Dio();
    final response = await dio.get('$SERVER_URL/accounts/getOfferProducts/');

    if (response.statusCode == 200) {
      final jsonResponse = response.data;

      if (jsonResponse["Status"] == "1") {
        List<ProductModel> specialOfferProducts = (jsonResponse["Data"] as List)
            .map((json) => ProductModel.fromJson(json))
            .toList();

        return specialOfferProducts;
      } else {
        throw Exception('Error: ${jsonResponse["message"]}');
      }
    } else {
      throw Exception('Failed to load products');
    }
  }

  static Future<List<BannerModel>> getBanner() async {
    final dio = Dio();
    final response = await dio.get('$SERVER_URL/accounts/banners/');

    if (response.statusCode == 200) {
      final jsonResponse = response.data;

      if (jsonResponse["Status"] == "1") {
        List<BannerModel> bannerData = (jsonResponse["Data"] as List)
            .map((json) => BannerModel.fromJson(json))
            .toList();

        return bannerData;
      } else {
        throw Exception('Error: ${jsonResponse["message"]}');
      }
    } else {
      throw Exception('Failed to load products');
    }
  }

  static Future<List<TrendingBrandModel>> getBrands() async {
    final dio = Dio();
    final response = await dio.get('$SERVER_URL/accounts/getTrendingBrands/');

    if (response.statusCode == 200) {
      final jsonResponse = response.data;

      if (jsonResponse["Status"] == "1") {
        List<TrendingBrandModel> brandData = (jsonResponse["Data"] as List)
            .map((json) => TrendingBrandModel.fromJson(json))
            .toList();

        return brandData;
      } else {
        throw Exception('Error: ${jsonResponse["message"]}');
      }
    } else {
      throw Exception('Failed to load products');
    }
  }
  static Future<List<CartModel>> getCart() async {
    final dio = Dio();
    final response = await dio.get('$SERVER_URL/accounts/cart/');

    if (response.statusCode == 200) {
      final jsonResponse = response.data;

      if (jsonResponse["Status"] == "1") {
        List<CartModel> cartList = (jsonResponse["Data"] as List)
            .map((json) => CartModel.fromJson(json))
            .toList();

        return cartList;
      } else {
        throw Exception('Error: ${jsonResponse["message"]}');
      }
    } else {
      throw Exception('Failed to load cart items');
    }
  }

}
