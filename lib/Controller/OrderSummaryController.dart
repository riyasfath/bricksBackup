import 'package:bricksnmix/domain/addressModel.dart';
import 'package:bricksnmix/domain/orderSummaryProductModel.dart';
import 'package:bricksnmix/services/order_summary_services.dart';
import 'package:get/get.dart';

class OrderSummaryController extends GetxController {
  RxBool getSelectedAddressLoading = false.obs;
  RxBool getOrderSummaryLoading = false.obs;
  var addressList = <AddressModel>[].obs;
  var orderSummaryList = <OrderSummaryProductModel>[].obs;
  RxDouble actualPrices = 0.0.obs;
  RxDouble offerPrice = 0.0.obs;
  RxDouble deliveryCharge = 0.0.obs;
  RxDouble totalPrice = 0.0.obs;

  @override
  void onInit() {
    print("-------------- oninit function called---------------");
    getAddresses();
    getOrderSummary();
    super.onInit();
  }

  Future<void> getAddresses() async {
    try {
      getSelectedAddressLoading(true);
      List<AddressModel> addressItems =
          await OrderSummaryServices.getSelectedAddress();
      if (addressItems != null && addressItems.isNotEmpty) {
        addressList.value = addressItems;
      } else {
        addressList.clear();
      }
    } catch (e) {
      print(e);
    } finally {
      getSelectedAddressLoading(false);
      update();
    }
  }

  Future<void> getOrderSummary() async {
    try {
      getOrderSummaryLoading(true); // Indicate loading state

      // Call the modified API function
      OrderSummaryResponse orderSummaryResponse =
          await OrderSummaryServices.getOrderSummary();

      // Check if there are any products
      if (orderSummaryResponse.products.isNotEmpty) {
        // Populate the order summary list with products
        orderSummaryList.value = orderSummaryResponse.products;

        // Store the additional fields
        deliveryCharge.value = orderSummaryResponse
            .deliveryCharge; // You might need to declare these variables
        actualPrices.value =
            orderSummaryResponse.actualPrices; // Similar for these variables
        offerPrice.value = orderSummaryResponse.offerPrice;
        totalPrice.value = orderSummaryResponse.totalPrice;

        print(orderSummaryResponse.products);
      } else {
        orderSummaryList.clear(); // Clear if no products are present
      }
    } catch (e) {
      print(e); // Handle any exceptions
    } finally {
      getOrderSummaryLoading(false); // Indicate loading has finished
      update(); // Update the UI
    }
  }
}
