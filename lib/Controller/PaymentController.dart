import 'package:bricksnmix/Custom_Widget/snackbar/failure_snackbar.dart';
import 'package:bricksnmix/Custom_Widget/snackbar/success_snackbar.dart';
import 'package:bricksnmix/Screens/OrderFlow/order_requested_page.dart';
import 'package:bricksnmix/domain/razorpayInititateModel.dart';
import 'package:bricksnmix/services/payment_services.dart';
import 'package:bricksnmix/services/place_order_services.dart';
import 'package:get/get.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';

class PaymentController extends GetxController {
  var selectedValue = 0.obs;
  var errorMessage = ''.obs;
  RxBool isLoading = false.obs;
  RxBool isPaymentExpanded = true.obs;
  RxBool isRazorpayInitiateLoading = false.obs;
  RxString razorpayOrderId = "".obs;
  RxDouble amount = 0.0.obs;
  RxString razorpayKey = "".obs;
  RxString customerOrderNumber = "".obs;
  final Razorpay _razorpay = Razorpay();

  @override
  void onInit() {
    initiateRazorPay();
    super.onInit();
  }

  initiateRazorPay() {
    _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, _handlePaymentSuccess);
    _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, _handlePaymentError);
    _razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, _handleExternalWallet);
  }

  void _handlePaymentSuccess(PaymentSuccessResponse response) async {
    print("_handlePaymentSuccess =====================================>");

    String? result = await PaymentServices.confirmRazorpay(
      response.orderId!,
      response.paymentId!,
      response.signature!,
      customerOrderNumber.value,
    );

    if (result == null) {
      showCustomSnackbar('Payment Completed');
    } else {
      showFailureSnackbar('Error', "Error Occured");
    }
  }

  void _handlePaymentError(PaymentFailureResponse response) {}

  void _handleExternalWallet(ExternalWalletResponse response) {}

  void updateRadioButton(value) {
    selectedValue(value);
    errorMessage.value = '';
  }

  void makeisPaymentExpandedFalse() {
    isPaymentExpanded.value = false;
  }

  void changePaymentExpanded() {
    isPaymentExpanded.value = !isPaymentExpanded.value;
  }

  void setErrorMessage(String message) {
    errorMessage.value = message;
  }

  Future<void> placeOrder() async {
    try {
      isLoading(true);

      String? errorMessage = await PlaceOrderServices.placeOrder();

      if (errorMessage == null) {
        // showCustomSnackbar('New Address Created');

        Get.to(() => const OrderRequestedPage());
      } else {
        showFailureSnackbar('Error', errorMessage);
      }
    } catch (e) {
      showFailureSnackbar('Error', 'Failed To Add Address');
    } finally {
      isLoading(false);
    }
  }

  Future<void> razorpayInitiate() async {
    try {
      print("razorpay initiate function called===");
      isRazorpayInitiateLoading(true);

      RazorpayInitiateResponse? response =
          await PaymentServices.razorpayInitiate();

      if (response != null) {
        razorpayOrderId.value = response.razorpayOrderId;
        amount.value = response.amount;
        razorpayKey.value = response.razorpayKey;
        customerOrderNumber.value = response.customerOrderNumber;

        openSession(
          amount: response.amount,
          orderId: response.razorpayOrderId,
          razorPayKey: response.razorpayKey,
        );
      } else {
        showFailureSnackbar('Error', "Failed to initital Razorpay");
      }
    } catch (e) {
      showFailureSnackbar('Error', 'Failed To Initiate Razorpay');
    } finally {
      isRazorpayInitiateLoading(false);
    }
  }

  void openSession({
    required num amount,
    required String orderId,
    required String razorPayKey,
  }) {
    var options = {
      'key': razorPayKey,
      'amount': amount,
      'name': 'Company Name',
      'order_id': orderId,
      'description': 'Description for order',
      'timeout': 60,
      'prefill': {
        'contact': '9123456789',
        'email': 'flutterwings304@gmail.com',
      }
    };

    _razorpay.open(options);
  }
}
