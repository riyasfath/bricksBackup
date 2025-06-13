import 'package:bricksnmix/Custom_Widget/snackbar/failure_snackbar.dart';
import 'package:bricksnmix/Screens/OrderFlow/order_requested_page.dart';
import 'package:bricksnmix/services/place_order_services.dart';
import 'package:get/get.dart';

class PaymentController extends GetxController {
  var selectedValue = 0.obs;
  var errorMessage = ''.obs;
  RxBool isLoading = false.obs;
  RxBool isPaymentExpanded = true.obs;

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
}
