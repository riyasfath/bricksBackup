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

  @override
  void dispose() {
    _razorpay.clear();
    super.dispose();
  }

  void initiateRazorPay() {
    _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, _handlePaymentSuccess);
    _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, _handlePaymentError);
    _razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, _handleExternalWallet);
  }

  void _handlePaymentSuccess(PaymentSuccessResponse response) async {
    String? result = await PaymentServices.confirmRazorpay(
      response.orderId!,
      response.paymentId!,
      response.signature!,
      customerOrderNumber.value,
    );

    if (result == null) {
      showCustomSnackbar('Payment Completed');
      Get.to(() => const OrderRequestedPage());
    } else {
      showFailureSnackbar('Error', "Error Occured");
    }
  }

  void _handlePaymentError(PaymentFailureResponse response) {
    // Log or handle specific error codes if needed
    print('Payment failed: ${response.code} | ${response.message}');

    showFailureSnackbar(
      'Payment Failed',
      response.message ?? 'An unknown error occurred during payment.',
    );
  }

  void _handleExternalWallet(ExternalWalletResponse response) {
    print('External Wallet Selected: ${response.walletName}');

    showFailureSnackbar(
      'External Wallet Selected',
      'You selected ${response.walletName}. Please complete payment through it.',
    );
  }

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
      'name': 'Bricksnmix',
      'image': 'assets/bricknmixlogo.png',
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
