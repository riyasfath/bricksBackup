import 'package:bricksnmix/domain/addressModel.dart';
import 'package:bricksnmix/services/auth_storage.dart';
import 'package:bricksnmix/utils/config.dart';
import 'package:bricksnmix/utils/constants.dart';
import 'package:bricksnmix/utils/helpers.dart';
import 'package:dio/dio.dart';

class AddressServices {
  static String SERVER_URL = ApiConfig.baseUrl;

  static Future<String?> addAddress(
    String pName,
    String pMobileNumber,
    String pHouseName,
    String pPlace,
    int pPincode,
    String pLandmark,
    String pState,
    String pCountry,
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

      var data = {
        'name': pName,
        'mobile': pMobileNumber,
        'housename': pHouseName,
        'city': pPlace,
        'pincode': pPincode,
        'landmark': pLandmark,
        'state': pState,
        'country': pCountry,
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

  static Future<List<AddressModel>> getAddress() async {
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
      ApiConstants.addAddressEndpoint,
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

  static Future<String?> deleteFromAddress(int pAddressId) async {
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

      final response = await dio.delete(
        ApiConstants.deleteAddressByIdEndpoint(pAddressId),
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

  static Future<String?> selectDeliveryAddress(int pAddressId) async {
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

      var data = {
        'addressId': pAddressId,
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

  static Future<List<AddressModel>> getAddressById(int pAddressId) async {
    try {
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
        ApiConstants.getAddressByIdEndpoint(pAddressId),
        options: options,
      );

      if (response.statusCode == 200) {
        Map<String, dynamic> jsonData = response.data;

        if (jsonData["Status"] == "1") {
          var addressData = jsonData["data"];

          if (addressData is List) {
            return addressData
                .map((json) => AddressModel.fromJson(json))
                .toList();
          } else if (addressData is Map<String, dynamic>) {
            return [AddressModel.fromJson(addressData)];
          } else {
            throw Exception(
                "Unexpected data format: ${addressData.runtimeType}");
          }
        } else {
          throw Exception('Error: ${jsonData["message"]}');
        }
      } else {
        throw Exception('Failed to load Address');
      }
    } on DioException catch (e) {
      throw Exception('DioException: ${e.message}');
    } catch (e) {
      throw Exception('Unexpected error: $e');
    }
  }

  static Future<String?> updateAddress(
      int pAddressId,
      String pName,
      String pMobileNumber,
      String pHouseName,
      String pPlace,
      int pPincode,
      String pLandmark,
      String pState,
      String pCountry) async {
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

      var data = {
        'name': pName,
        'mobile': pMobileNumber,
        'housename': pHouseName,
        'city': pPlace,
        'pincode': pPincode,
        'landmark': pLandmark,
        'state': pState,
        'country': pCountry,
      };

      final response = await dio.patch(
        ApiConstants.updateAddressEndpoint(pAddressId),
        options: options,
        data: data,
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

  static Future<String?> selectDefaultAddress(
    int p_address_id,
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

      var data = {
        "default_address": p_address_id,
      };

      final response = await dio.post(
        ApiConstants.selectDeliveryAddressEndpoint,
        options: options,
        data: data,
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
