import 'package:bricksnmix/Controller/LoginController.dart';
import 'package:bricksnmix/domain/cartModel.dart';
import 'package:bricksnmix/services/auth_storage.dart';
import 'package:bricksnmix/utils/config.dart';
import 'package:bricksnmix/utils/helpers.dart';
import 'package:dio/dio.dart';
import '../utils/constants.dart';
import 'package:dio/dio.dart' as dio;

class CartServices {
  static String SERVER_URL = ApiConfig.baseUrl;

  static Future<List<CartModel>> getCart(
    LoginController loginController,
  ) async {
    final dioInstance = dio.Dio();
    final dio.Response response;

    if (loginController.checkingIsLoggedIn.value) {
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

      response = await dioInstance.get(
        ApiConstants.getCartEndpoint,
        options: options,
      );
    } else {
      final sessionId = await getSessionId();

      if (sessionId == null) {
        print("No session id found for this user");
        return [];
      }

      final options = Options(
        headers: {
          'Cookie': 'sessionid=$sessionId',
        },
      );

      response = await dioInstance.get(
        ApiConstants.getCartEndpoint,
        options: options,
      );
    }

    if (response.statusCode == 200) {
      Map<String, dynamic> jsonData = response.data;
      List<dynamic> cartJson = jsonData["items"];

      print("response -------dieiie");
      print(cartJson);
      print(cartJson.length);

      if (jsonData["Status"] == "1") {
        List<CartModel> cartList =
            cartJson.map((json) => CartModel.fromJson(json)).toList();

        return cartList;
      } else {
        throw Exception('Error: ${jsonData["message"]}');
      }
    } else {
      throw Exception('Failed to load cart items');
    }
  }

  static Future<String?> addToCart(
    int pProductId,
    int pSelectedQuantity,
    LoginController loginController,
  ) async {
    try {
      final dioInstance = dio.Dio();
      final dio.Response response;

      var data = {
        'product_id': pProductId,
        'quantity': pSelectedQuantity,
      };

      if (loginController.checkingIsLoggedIn.value) {
        print("login success ful so if condition called in add cart");
        final token = await getToken();

        if (token == null) {
          return 'No Token Found';
        }

        final options = Options(
          headers: {
            'Authorization': 'Token $token',
          },
        );

        response = await dioInstance.post(
          ApiConstants.addToCartEndpoint,
          options: options,
          data: data,
        );
      } else {
        print("else case called -");
        final sessionId = await getSessionId();

        if (sessionId == null) {
          response = await dioInstance.post(
            ApiConstants.addToCartEndpoint,
            data: data,
          );
        } else {
          final options = Options(
            headers: {
              'Cookie': 'sessionid=$sessionId',
            },
          );
          response = await dioInstance.post(
            ApiConstants.addToCartEndpoint,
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
            orElse: () => "haii",
          );

          if (sessionId != null) {
            final sessionIdValue = sessionId
                .split(';')
                .firstWhere(
                  (part) => part.contains('sessionid'),
                )
                .split('=')
                .last;

            print("session id ===> $sessionIdValue");

            await storeSessionId(sessionIdValue);
          } else {
            print('Session ID not found in cookies.');
          }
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

  static Future<String?> deleteFromCart(
    int pProductId,
    LoginController loginController,
  ) async {
    try {
      final dioInstance = dio.Dio();
      final dio.Response response;

      var data = {
        'product_id': pProductId,
      };

      if (loginController.checkingIsLoggedIn.value) {
        final token = await getToken();

        if (token == null) {
          return 'No Token Found';
        }

        final options = Options(
          headers: {
            'Authorization': 'Token $token',
          },
        );

        response = await dioInstance.delete(
          ApiConstants.deleteFromCartEndpoint,
          options: options,
          data: data,
        );
      } else {
        final sessionId = await getSessionId();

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
          ApiConstants.deleteFromCartEndpoint,
          options: options,
          data: data,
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

  static Future<String?> updateCart(
    int pProductId,
    int pQuantity,
    LoginController loginController,
  ) async {
    try {
      final dioInstance = dio.Dio();
      final dio.Response response;

      var data = {
        'product_id': pProductId,
        'quantity': pQuantity,
      };
      if (loginController.checkingIsLoggedIn.value) {
        final token = await getToken();

        if (token == null) {
          return 'No Token Found';
        }
        final options = Options(
          headers: {
            'Authorization': 'Token $token',
          },
        );
        response = await dioInstance.post(
          ApiConstants.updateCartQuantityEndpoint,
          options: options,
          data: data,
        );
      } else {
        final sessionId = await getSessionId();

        if (sessionId == null) {
          print("No session id found for this user");
          return null;
        }

        final options = Options(
          headers: {
            'Cookie': 'sessionid=$sessionId',
          },
        );
        response = await dioInstance.post(
          ApiConstants.updateCartQuantityEndpoint,
          options: options,
          data: data,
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
}
