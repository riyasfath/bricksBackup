import 'package:bricksnmix/domain/reviewModel.dart';
import 'package:bricksnmix/services/auth_storage.dart';
import 'package:bricksnmix/utils/config.dart';
import 'package:bricksnmix/utils/constants.dart';
import 'package:bricksnmix/utils/helpers.dart';
import 'package:dio/dio.dart';

class RatingServices {
  static String SERVER_URL = ApiConfig.baseUrl;

  static Future<String?> addReview(
    int pProductId,
    double pRating,
    String pComments,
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
        'product_id': pProductId,
        'rating': pRating,
        'comments': pComments,
      };

      final response = await dio.post(
        ApiConstants.addProductReviewsEndPoint,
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

  static Future<List<ReviewModel>> getReviews(int productId) async {
    final dio = Dio();

    final response = await dio.get(
      ApiConstants.getProductReviewsEndPoint(productId),
    );

    if (response.statusCode == 200) {
      Map<String, dynamic> jsonData = response.data;
      List<dynamic> reviewJson = jsonData["Data"];

      if (jsonData["Status"] == "1") {
        List<ReviewModel> reviewList =
            reviewJson.map((json) => ReviewModel.fromJson(json)).toList();

        return reviewList;
      } else {
        throw Exception('Error: ${jsonData["message"]}');
      }
    } else {
      throw Exception('Failed to load Reviews');
    }
  }

  static Future<String?> addAppReview(double pRating) async {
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
        'rating': pRating,
      };

      final response = await dio.post(
        ApiConstants.addAppRatingEndPoint,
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
