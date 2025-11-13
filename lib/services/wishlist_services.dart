import 'package:bricksnmix/Controller/auth_controllers/AccessController.dart';
import 'package:bricksnmix/domain/wishlistModel.dart';
import 'package:bricksnmix/services/auth_storage.dart';
import 'package:bricksnmix/utils/config.dart';
import 'package:bricksnmix/utils/constants.dart';
import 'package:bricksnmix/utils/helpers.dart';
import 'package:dio/dio.dart';
import 'package:dio/dio.dart' as dio;

class WishlistServices {
  static String SERVER_URL = ApiConfig.baseUrl;

  static Future<String?> addToWishlistFromCart(
    int pProductId,
    AccessController accessController,
  ) async {
    try {
      final dioInstance = dio.Dio();
      final dio.Response response;

      var data = {
        'product_id': pProductId,
      };

      if (accessController.checkingIsLoggedIn.value) {
        final token = await getToken();

        if (token == null) {
          return 'No Token Found';
        }

        final options = Options(
          headers: {
            'Authorization': 'JWT $token',
          },
        );

        response = await dioInstance.post(
          ApiConstants.addToWishlistFromCartEndpoint,
          options: options,
          data: data,
        );
      } else {
        final sessionId = await getStoredSessionId();

        if (sessionId == null) {
          response = await dioInstance.post(
            ApiConstants.addToWishlistFromCartEndpoint,
            data: data,
          );
        } else {
          final options = Options(
            headers: {
              'Cookie': 'sessionid=$sessionId',
            },
          );

          response = await dioInstance.post(
            ApiConstants.addToWishlistFromCartEndpoint,
            options: options,
            data: data,
          );
        }
      }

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

  static Future<Map<String, dynamic>> getWishlistProducts(
    AccessController accessController,
  ) async {
    final dioInstance = dio.Dio();
    final dio.Response response;

    if (accessController.checkingIsLoggedIn.value) {
      final token = await getToken();

      if (token == null) {
        print('No token found');
        return {"total_price": 0.0, "items": []};
      }

      final options = Options(
        headers: {
          'Authorization': 'JWT $token',
        },
      );

      response = await dioInstance.get(
        ApiConstants.addToWishlistEndpoint,
        options: options,
      );
    } else {
      final sessionId = await getStoredSessionId();

      if (sessionId == null) {
        print("No session id found for this user");
        return {"total_price": 0.0, "items": []};
      }

      final options = Options(
        headers: {
          'Cookie': 'sessionid=$sessionId',
        },
      );
      response = await dioInstance.get(
        ApiConstants.addToWishlistEndpoint,
        options: options,
      );
    }

    if (response.statusCode == 200) {
      Map<String, dynamic> jsonData = response.data;
      if (jsonData["Status"] == "1") {
        double totalPrice = (jsonData["total_price"] ?? 0.0).toDouble();
        List<WishlistModel> wishlistList = (jsonData["items"] as List)
            .map((json) => WishlistModel.fromJson(json))
            .toList();

        return {
          "total_price": totalPrice,
          "items": wishlistList,
        };
      } else {
        throw Exception('Error: ${jsonData["message"]}');
      }
    } else {
      throw Exception('Failed to load wishlist items');
    }
  }

  static Future<String?> deleteFromWishlist(
    int pProductId,
    AccessController accessController,
  ) async {
    try {
      final dioInstance = dio.Dio();
      final dio.Response response;

      if (accessController.checkingIsLoggedIn.value) {
        final token = await getToken();

        if (token == null) {
          return 'No Token Found';
        }

        final options = Options(
          headers: {
            'Authorization': 'JWT $token',
          },
        );

        response = await dioInstance.delete(
          ApiConstants.deleteProductFromWishlistEndpoint(pProductId),
          options: options,
        );
      } else {
        final sessionId = await getStoredSessionId();

        if (sessionId == null) {
          print("No session id found for this user");
          return null;
        }

        final options = Options(
          headers: {
            'Cookie': 'sessionid=$sessionId',
          },
        );

        response = await dioInstance.delete(
          ApiConstants.deleteProductFromWishlistEndpoint(pProductId),
          options: options,
        );
      }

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

  static Future<String?> addToWishlist(
    int pProductId,
    AccessController accessController,
  ) async {
    try {
      final dioInstance = dio.Dio();
      final dio.Response response;

      var data = {
        'product_id': pProductId,
      };

      if (accessController.checkingIsLoggedIn.value) {
        final token = await getToken();
        if (token == null) {
          return 'No Token Found';
        }

        final options = Options(
          headers: {
            'Authorization': 'JWT $token',
          },
        );

        response = await dioInstance.post(
          ApiConstants.addToWishlistEndpoint,
          options: options,
          data: data,
        );
      } else {
        final sessionId = await getStoredSessionId();

        if (sessionId == null) {
          response = await dioInstance.post(
            ApiConstants.addToWishlistEndpoint,
            data: data,
          );
        } else {
          final options = Options(
            headers: {
              'Cookie': 'sessionid=$sessionId',
            },
          );

          response = await dioInstance.post(
            ApiConstants.addToWishlistEndpoint,
            options: options,
            data: data,
          );
        }
      }

      if (response.statusCode == 201) {
        final cookies = response.headers['set-cookie'];

        if (cookies != null) {
          final sessionId = cookies.firstWhere(
            (cookie) => cookie.contains('sessionid'),
            orElse: () => "no session id found",
          );

          final sessionIdValue = sessionId
              .split(';')
              .firstWhere(
                (part) => part.contains('sessionid'),
              )
              .split('=')
              .last;

          await storeSessionId(sessionIdValue);
        } else {
          print('No cookies in response headers.');
        }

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
