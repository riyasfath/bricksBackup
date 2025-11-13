import 'package:bricksnmix/domain/orderModel.dart';
import 'package:bricksnmix/services/auth_storage.dart';
import 'package:bricksnmix/utils/config.dart';
import 'package:bricksnmix/utils/constants.dart';
import 'package:bricksnmix/utils/helpers.dart';
import 'package:dio/dio.dart';

class OrderServices {
  static String SERVER_URL = ApiConfig.baseUrl;

  static Future<List<OrdersModel>> getAllOrder() async {
    final dio = Dio();
    final token = await getToken();

    if (token == null) {
      print('No token found');
      return [];
    }

    final options = Options(
      headers: {
        'Authorization': 'JWT $token',
      },
    );

    final response = await dio.get(
      ApiConstants.getAllOrdersEndpoint,
      options: options,
    );

    if (response.statusCode == 200) {
      Map<String, dynamic> jsonData = response.data;
      List<dynamic> allOrderJson = jsonData["Data"];

      if (jsonData["Status"] == "1") {
        List<OrdersModel> OrderList =
            allOrderJson.map((json) => OrdersModel.fromJson(json)).toList();

        return OrderList;
      } else {
        throw Exception('Error: ${jsonData["message"]}');
      }
    } else {
      throw Exception('Failed to load Order');
    }
  }

  // Fetch order by ID
  static Future<OrdersModel?> getOrderById(int orderId) async {
    final dio = Dio();
    final token = await getToken();

    if (token == null) {
      print('No token found');
      return null;
    }

    final options = Options(
      headers: {
        'Authorization': 'JWT $token',
      },
    );

    final response = await dio.get(
      ApiConstants.getOrderByIdEndpoint(orderId),
      options: options,
    );

    if (response.statusCode == 200) {
      Map<String, dynamic> jsonData = response.data;

      if (jsonData["Status"] == "1") {
        return OrdersModel.fromJson(jsonData["Data"]);
      } else {
        throw Exception('Error: ${jsonData["message"]}');
      }
    } else {
      throw Exception('Failed to load order');
    }
  }

  static Future<List<OrdersModel>> getPendingOrder() async {
    final dio = Dio();
    final token = await getToken();

    if (token == null) {
      print('No token found');
      return [];
    }

    final options = Options(
      headers: {
        'Authorization': 'JWT $token',
      },
    );

    final response = await dio.get(
      ApiConstants.getPendingOrdersEndpoint,
      options: options,
    );

    if (response.statusCode == 200) {
      Map<String, dynamic> jsonData = response.data;
      List<dynamic> pendingOrderJson = jsonData["Data"];

      if (jsonData["Status"] == "1") {
        List<OrdersModel> pendingOrderList =
            pendingOrderJson.map((json) => OrdersModel.fromJson(json)).toList();

        return pendingOrderList;
      } else {
        throw Exception('Error: ${jsonData["message"]}');
      }
    } else {
      throw Exception('Failed to load Pending Order');
    }
  }

  static Future<List<OrdersModel>> getDeliveredOrder() async {
    final dio = Dio();
    final token = await getToken();

    if (token == null) {
      print('No token found');
      return [];
    }

    final options = Options(
      headers: {
        'Authorization': 'JWT $token',
      },
    );

    final response = await dio.get(
      ApiConstants.getDeliveredOrdersEndpoint,
      options: options,
    );

    if (response.statusCode == 200) {
      Map<String, dynamic> jsonData = response.data;
      List<dynamic> deliveredOrderJson = jsonData["Data"];

      if (jsonData["Status"] == "1") {
        List<OrdersModel> deliveredOrderList = deliveredOrderJson
            .map((json) => OrdersModel.fromJson(json))
            .toList();

        return deliveredOrderList;
      } else {
        throw Exception('Error: ${jsonData["message"]}');
      }
    } else {
      throw Exception('Failed to load Delivered Order');
    }
  }

  static Future<List<OrdersModel>> getCancelledOrder() async {
    final dio = Dio();
    final token = await getToken();

    if (token == null) {
      print('No token found');
      return [];
    }

    final options = Options(
      headers: {
        'Authorization': 'JWT $token',
      },
    );

    final response = await dio.get(
      ApiConstants.getCancelledOrdersEndpoint,
      options: options,
    );

    if (response.statusCode == 200) {
      Map<String, dynamic> jsonData = response.data;
      List<dynamic> cancelledOrderJson = jsonData["Data"];

      if (jsonData["Status"] == "1") {
        List<OrdersModel> cancelledOrderList = cancelledOrderJson
            .map((json) => OrdersModel.fromJson(json))
            .toList();

        return cancelledOrderList;
      } else {
        throw Exception('Error: ${jsonData["message"]}');
      }
    } else {
      throw Exception('Failed to load Cancelled Order');
    }
  }

  static Future<String?> cancelOrder(
    String orderId,
    int productId,
  ) async {
    try {
      final dio = Dio();
      final token = await getToken();

      if (token == null) {
        return 'No Token Found';
      }

      final options = Options(
        headers: {
          'Authorization': 'JWT $token',
        },
      );

      final response = await dio.get(
        ApiConstants.cancelOrderEndpoint(orderId, productId),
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
