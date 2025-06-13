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
  RxInt quantity = 0.obs;

  @override
  void onInit() {
    getAddresses();
    getOrderSummary();
    super.onInit();
  }

  Future<void> getAddresses() async {
    try {
      getSelectedAddressLoading(true);
      List<AddressModel> addressItems =
          await OrderSummaryServices.getSelectedAddress();
      if (addressItems.isNotEmpty) {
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
      getOrderSummaryLoading(true);

      OrderSummaryResponse orderSummaryResponse =
          await OrderSummaryServices.getOrderSummary();

      if (orderSummaryResponse.products.isNotEmpty) {
        orderSummaryList.value = orderSummaryResponse.products;

        print("offer price = ${orderSummaryResponse.offerPrice}");
        print("total price = ${orderSummaryResponse.totalPrice}");

        deliveryCharge.value = orderSummaryResponse.deliveryCharge;
        actualPrices.value = orderSummaryResponse.actualPrices;
        offerPrice.value = orderSummaryResponse.offerPrice;
        totalPrice.value = orderSummaryResponse.totalPrice;
        quantity.value = orderSummaryList[0].quantity;
      } else {
        orderSummaryList.clear();
      }
    } catch (e) {
      print(e);
    } finally {
      getOrderSummaryLoading(false);
      update();
    }
  }
}
