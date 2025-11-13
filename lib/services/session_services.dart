import 'package:bricksnmix/Controller/CartController.dart';
import 'package:bricksnmix/Controller/auth_controllers/LoginController.dart';
import 'package:bricksnmix/domain/Hive/cartcount_items.dart';
import 'package:bricksnmix/services/auth_storage.dart';
import 'package:bricksnmix/utils/config.dart';
import 'package:bricksnmix/utils/constants.dart';
import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:hive/hive.dart';
import 'package:dio/dio.dart' as dio;

class SessionServices {
  static String SERVER_URL = ApiConfig.baseUrl;

  // Define a late variable to hold the Hive box for CartCountItems
  static late Box<CartCountItems> cartBox;

  // Initialize the cartBox (must be called before accessing cartBox)
  static Future<void> initializeCartBox() async {
    cartBox = await Hive.openBox<CartCountItems>('cartCountBox');
  }

  // Function to ensure cartBox is initialized
  static Future<void> _ensureCartBoxInitialized() async {
    if (!cartBox.isOpen) {
      await initializeCartBox();
    }
  }

  static Future<String?> getSessionId(
    LoginController loginController,
  ) async {
    final dioInstance = dio.Dio();
    dio.Response? response;

    await _ensureCartBoxInitialized();

    final token = await getToken();

    print("token ===> $token");

    if (token == null) {
      final sessionId = await getStoredSessionId();
      if (sessionId == null) {
        response = await dioInstance.get(
          ApiConstants.getSessionIdEndPoint,
        );
      } else {
        final options = Options(
          headers: {
            'Cookie': 'sessionid=$sessionId',
          },
        );
        response = await dioInstance.get(
          ApiConstants.getSessionIdEndPoint,
          options: options,
        );
      }
    } else {
      final options = Options(
        headers: {
          'Authorization': 'JWT $token',
        },
      );
      response = await dioInstance.get(
        ApiConstants.getSessionIdEndPoint,
        options: options,
      );
    }

    print("---- sesssion id calling ===>");
    print("response = ${response.statusCode}");

    if (response.statusCode == 200) {
      final cookies = response.headers['set-cookie'];

      int dataValue = response.data['Data'];
      print("$dataValue ---------------------- WWWWWxxxx");

      final CartController cartController = Get.find<CartController>();
      cartController.hiveCartCount.value = dataValue;
      cartController.updateCartCount(dataValue);

      await cartBox.put(
        'cartCountKey',
        CartCountItems(cartCount: dataValue),
      );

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
      }

      return "success";
    } else {
      return "failure";
    }
  }

  static Future<void> getFastMovingProducts() async {
    final dioInstance = dio.Dio();
    final dio.Response response;

    response = await dioInstance.get(
      "https://test-app.hashcotechnologies.com/api/categories/",
    );

    if (response.statusCode == 200) {
      final jsonResponse = response.data;

      if (jsonResponse["status"] == "1") {
        print(jsonResponse["data"][0]);
      } else {
        throw Exception('Error: ${jsonResponse["message"]}');
      }
    } else {
      throw Exception('Failed to load products');
    }
  }
}
