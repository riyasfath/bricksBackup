import 'package:bricksnmix/domain/countriesModel.dart';
import 'package:bricksnmix/domain/stateModel.dart';
import 'package:bricksnmix/utils/config.dart';
import 'package:bricksnmix/utils/constants.dart';
import 'package:dio/dio.dart';

class CountryService {
  static String SERVER_URL = ApiConfig.baseUrl;

  static Future<List<CountriesModel>> getCountries() async {
    final dio = Dio();
    try {
      final response = await dio.get(ApiConstants.countriesEndpoint);

      if (response.statusCode == 200) {
        final responseData = response.data;

        if (responseData is Map<String, dynamic> &&
            responseData.containsKey("Data")) {
          List<CountriesModel> countryData = (responseData["Data"] as List)
              .map((json) => CountriesModel.fromJson(json))
              .toList();

          return countryData;
        } else {
          throw Exception("Invalid response format");
        }
      } else {
        throw Exception('Failed to load countries: ${response.statusMessage}');
      }
    } catch (e) {
      throw Exception('Error fetching countries: $e');
    }
  }

  // Fetch states based on selected country
  static Future<List<StatesModel>> getStates(String country) async {
    final dio = Dio();
    try {
      final response =
          await dio.get('${ApiConstants.statesEndpoint}?country=$country');

      if (response.statusCode == 200) {
        final responseData = response.data;

        if (responseData is Map<String, dynamic> &&
            responseData.containsKey("Data")) {
          List<StatesModel> stateData = (responseData["Data"] as List)
              .map((json) => StatesModel.fromJson(json))
              .toList();

          return stateData;
        } else {
          throw Exception("Invalid response format");
        }
      } else {
        throw Exception('Failed to load states: ${response.statusMessage}');
      }
    } catch (e) {
      throw Exception('Error fetching states: $e');
    }
  }
}
