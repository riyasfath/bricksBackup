import 'package:bricksnmix/services/auth_storage.dart';
import 'package:bricksnmix/utils/constants.dart';
import 'package:bricksnmix/utils/helpers.dart';
import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class AddressServices {
  static String SERVER_URL = dotenv.env['SERVER_URL']!;

  static Future<String?> addAddress(
    String pName,
    String pMobileNumber,
    String pHouseName,
    String pPlace,
    int pPincode,
    String pLandmark,
  ) async {
    try {
      final dio = Dio();
      final token = await getToken();

      if (token == null) {
        return 'No Token Found';
      }

      final options = Options(
        headers: {
          'Authorization': 'Token $token',
        },
      );

      var data = {
        'name': pName,
        'mobile': pMobileNumber,
        'housename': pHouseName,
        'place': pPlace,
        'pincode': pPincode,
        'landmark': pLandmark,
        // 'state': pState,
      };

      final response = await dio.post(
        ApiConstants.addAddressEndpoint,
        options: options,
        data: data,
      );

      if (response.statusCode == 201) {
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
