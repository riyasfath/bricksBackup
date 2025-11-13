import 'package:bricksnmix/domain/razorpayInititateModel.dart';
import 'package:bricksnmix/services/auth_storage.dart';
import 'package:bricksnmix/utils/config.dart';
import 'package:bricksnmix/utils/constants.dart';
import 'package:bricksnmix/utils/helpers.dart';
import 'package:dio/dio.dart';

class PaymentServices {
  static String SERVER_URL = ApiConfig.baseUrl;

  static Future<RazorpayInitiateResponse?> razorpayInitiate() async {
    try {
      final dio = Dio();
      final token = await getToken();

      if (token == null) {
        throw Exception('No Token Found');
      }

      final options = Options(
        headers: {
          'Authorization': 'JWT $token',
        },
      );

      final response = await dio.post(
        ApiConstants.razorpayInitiateEndpoint,
        options: options,
      );

      if (response.statusCode == 201) {
        print("initiate razorpay function success");
        return RazorpayInitiateResponse.fromJson(response.data);
      } else {
        throw Exception(formatErrorMessages(response.data));
      }
    } on DioException catch (e) {
      print("error => $e");
      throw Exception(formatErrorMessages(e.response?.data));
    } catch (e) {
      throw Exception('An unexpected error occurred');
    }
  }

  static Future<String?> confirmRazorpay(
    String razorpayOrderId,
    String razorpayPaymentId,
    String razorpaySignature,
    String customerOrderNumber,
  ) async {
    try {
      final dio = Dio();
      final token = await getToken();

      if (token == null) {
        throw Exception('No Token Found');
      }
      final options = Options(
        headers: {
          'Authorization': 'JWT $token',
        },
      );

      print("razorpayOrderId => $razorpayOrderId");
      print("razorpayPaymentId => $razorpayPaymentId");
      print("razorpaySignature => $razorpaySignature");
      print("customerOrderNumber => $customerOrderNumber");

      var data = {
        'razorpay_order_id': razorpayOrderId,
        'razorpay_payment_id': razorpayPaymentId,
        'razorpay_signature': razorpaySignature,
        'customer_order_number': customerOrderNumber,
      };

      final response = await dio.patch(
        ApiConstants.razorpayConfirmEndpoint,
        options: options,
        data: data,
      );

      if (response.statusCode == 200) {
        print("initiate razorpay function success");
        return null;
      } else {
        return formatErrorMessages(response.data);
      }
    } on DioException catch (e) {
      print("error => $e");
      return formatErrorMessages(e.response?.data);
    } catch (e) {
      throw Exception('An unexpected error occurred');
    }
  }
}
