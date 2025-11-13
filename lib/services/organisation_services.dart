import 'package:bricksnmix/domain/organisationModel.dart';
import 'package:bricksnmix/services/auth_storage.dart';
import 'package:bricksnmix/utils/config.dart';
import 'package:bricksnmix/utils/constants.dart';
import 'package:bricksnmix/utils/helpers.dart';
import 'package:dio/dio.dart';

class OrganizationService {
  static String SERVER_URL = ApiConfig.baseUrl;

  // Fetch Organization Details
  static Future<List<OrganizationModel>> getOrganization() async {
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
      ApiConstants.organizationEndpoint,
      options: options,
    );

    if (response.statusCode == 200) {
      Map<String, dynamic> jsonData = response.data;
      List<dynamic> organizationJson = jsonData["data"];

      if (jsonData["status"] == "success" || jsonData["status"] == "1") {
        if (organizationJson.isEmpty) {
          return [];
        }
        return organizationJson
            .map((json) => OrganizationModel.fromJson(json))
            .toList();
      } else {
        throw Exception('Error: ${jsonData["message"]}');
      }
    } else {
      throw Exception('Failed to load Organization data');
    }
  }

  // Edit Organization Details
  static Future<String?> editOrganization(
    String name,
    String licenseNumber,
    String bankName,
    String accountNumber,
    String ifsc,
    String taxNumber,
    String address,
    String location,
    bool isOrganizationAvailable,
  ) async {
    try {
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

      var data = {
        'name': name,
        'license_number': licenseNumber,
        'bank_name': bankName,
        'account_number': accountNumber,
        'ifsc': ifsc,
        'tax_number': taxNumber,
        'address': address,
        'location': location,
      };

      Response response;

      if (isOrganizationAvailable) {
        print("patch pppppppppp");
        response = await dio.patch(
          ApiConstants.organizationEndpoint,
          options: options,
          data: data,
        );
      } else {
        print("post popopopopop");
        response = await dio.post(
          ApiConstants.organizationEndpoint,
          options: options,
          data: data,
        );
      }

      if (response.statusCode == 200 || response.statusCode == 201) {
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
