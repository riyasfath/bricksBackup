import 'package:bricksnmix/domain/addressModel.dart';
import 'package:bricksnmix/domain/orderSummaryProductModel.dart';
import 'package:bricksnmix/services/auth_storage.dart';
import 'package:bricksnmix/utils/config.dart';
import 'package:bricksnmix/utils/constants.dart';
import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class OrderSummaryServices {
  static String SERVER_URL = ApiConfig.baseUrl;

  static Future<List<AddressModel>> getSelectedAddress() async {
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
      ApiConstants.selectDeliveryAddressEndpoint,
      options: options,
    );

    if (response.statusCode == 200) {
      Map<String, dynamic> jsonData = response.data;
      List<dynamic> addressJson = jsonData["data"];

      if (jsonData["Status"] == "1") {
        List<AddressModel> addressList =
            addressJson.map((json) => AddressModel.fromJson(json)).toList();

        return addressList;
      } else {
        throw Exception('Error: ${jsonData["message"]}');
      }
    } else {
      throw Exception('Failed to load Address');
    }
  }

  // static Future<List<OrderSummaryProductModel>> getOrderSummary() async {
  //   final dio = Dio();
  //   final token = await getToken();

  //   if (token == null) {
  //     print('No token found');
  //     return [];
  //   }

  //   final options = Options(
  //     headers: {
  //       'Authorization': 'Token $token',
  //     },
  //   );

  //   final response = await dio.get(
  //     ApiConstants.orderSummaryEndpoint,
  //     options: options,
  //   );

  //   if (response.statusCode == 200) {
  //     Map<String, dynamic> jsonData = response.data;
  //     List<dynamic> productJson = jsonData["Data"];

  //     if (jsonData["Status"] == "1") {
  //       List<OrderSummaryProductModel> productList = productJson
  //           .map((json) => OrderSummaryProductModel.fromJson(json))
  //           .toList();

  //       return productList;
  //     } else {
  //       throw Exception('Error: ${jsonData["message"]}');
  //     }
  //   } else {
  //     throw Exception('Failed to load Address');
  //   }
  // }

  static Future<OrderSummaryResponse> getOrderSummary() async {
    final dio = Dio();
    final token = await getToken();

    // If token is not available, return a default response
    if (token == null) {
      print('No token found');
      return OrderSummaryResponse(
        products: [],
        deliveryCharge: 0.0,
        actualPrices: 0.0,
        offerPrice: 0.0,
        totalPrice: 0.0,
      );
    }

    final options = Options(
      headers: {
        'Authorization': 'Token $token',
      },
    );

    final response = await dio.get(
      ApiConstants.orderSummaryEndpoint,
      options: options,
    );

    // Check if the response is successful
    if (response.statusCode == 200) {
      Map<String, dynamic> jsonData = response.data;

      // Check the status of the API response
      if (jsonData["Status"] == "1") {
        // Return the parsed response
        return OrderSummaryResponse.fromJson(jsonData);
      } else {
        throw Exception('Error: ${jsonData["message"]}');
      }
    } else {
      throw Exception('Failed to load Address');
    }
  }
}
