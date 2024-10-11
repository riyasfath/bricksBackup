import 'package:bricksnmix/domain/addressModel.dart';
import 'package:bricksnmix/services/auth_storage.dart';
import 'package:bricksnmix/utils/config.dart';
import 'package:bricksnmix/utils/constants.dart';
import 'package:dio/dio.dart';

class OrderServices {
  static String SERVER_URL = ApiConfig.baseUrl;

  static Future<List<AddressModel>> getAllOrder() async {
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
      ApiConstants.getAllOrdersEndpoint,
      options: options,
    );

    if (response.statusCode == 200) {
      Map<String, dynamic> jsonData = response.data;
      List<dynamic> allOrderJson = jsonData["Data"];

      if (jsonData["Status"] == "1") {
        List<AddressModel> OrderList =
            allOrderJson.map((json) => AddressModel.fromJson(json)).toList();

        return OrderList;
      } else {
        throw Exception('Error: ${jsonData["message"]}');
      }
    } else {
      throw Exception('Failed to load Order');
    }
  }
}
