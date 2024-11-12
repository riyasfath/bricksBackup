import 'package:bricksnmix/services/auth_storage.dart';
import 'package:bricksnmix/utils/config.dart';
import 'package:bricksnmix/utils/constants.dart';
import 'package:dio/dio.dart';

class SessionServices {
  static String SERVER_URL = ApiConfig.baseUrl;

  static Future<String?> getSessionId() async {
    final dio = Dio();

    final response = await dio.get(ApiConstants.getSessionIdEndPoint);

    if (response.statusCode == 200) {
      final cookies = response.headers['set-cookie'];

      print("session id ==> $cookies");

      if (cookies != null) {
        final sessionId = cookies.firstWhere(
          (cookie) => cookie.contains('sessionid'),
          orElse: () => "no session id found",
        );

        if (sessionId != null) {
          final sessionIdValue = sessionId
              .split(';')
              .firstWhere(
                (part) => part.contains('sessionid'),
              )
              .split('=')
              .last;

          print("sessionIdValue ==> $sessionIdValue");

          await storeSessionId(sessionIdValue);
        } else {
          print('Session ID not found in cookies.');
        }
      }

      return "success";
    } else {
      return "failure";
    }
  }
}
