import 'package:bricksnmix/domain/addressModel.dart';
import 'package:bricksnmix/services/auth_storage.dart';
import 'package:bricksnmix/utils/constants.dart';
import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class OrderSummaryServices {
  static String SERVER_URL = dotenv.env['SERVER_URL']!;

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
}
