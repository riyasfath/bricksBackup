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

  RxDouble totalcgst = 0.0.obs;
  RxDouble totalsgst = 0.0.obs;
  RxDouble totalTax = 0.0.obs;

  RxInt quantity = 0.obs;

  @override
  void onInit() {
    getAddresses();
    getOrderSummary();
    super.onInit();
  }

  /// ✅ Fetch the selected address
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
      print("Address fetch error: $e");
    } finally {
      getSelectedAddressLoading(false);
      update();
    }
  }

  /// ✅ Fetch order summary & calculate tax
  Future<void> getOrderSummary() async {
    try {
      getOrderSummaryLoading(true);

      OrderSummaryResponse orderSummaryResponse =
          await OrderSummaryServices.getOrderSummary();

      if (orderSummaryResponse.products.isNotEmpty) {
        orderSummaryList.value = orderSummaryResponse.products;

        // Basic backend values
        deliveryCharge.value = orderSummaryResponse.deliveryCharge;
        actualPrices.value = orderSummaryResponse.actualPrices;
        offerPrice.value = orderSummaryResponse.offerPrice;
        totalPrice.value = orderSummaryResponse.totalPrice;

        // Calculate CGST/SGST for each product
        _calculateTotalTax();

        // Calculate total quantity (optional)
        quantity.value =
            orderSummaryList.fold(0, (sum, item) => sum + item.quantity);

        print("Offer price = ${offerPrice.value}");
        print("Total price = ${totalPrice.value}");
        print("CGST total = ${totalcgst.value}");
        print("SGST total = ${totalsgst.value}");
        print("Grand total = ${grandTotal.toStringAsFixed(2)}");
      } else {
        orderSummaryList.clear();
      }
    } catch (e) {
      print("Order summary fetch error: $e");
    } finally {
      getOrderSummaryLoading(false);
      update();
    }
  }

  /// ✅ Helper to calculate total CGST + SGST
  void _calculateTotalTax() {
    double cgstSum = 0.0;
    double sgstSum = 0.0;

    for (var product in orderSummaryList) {
      final itemTotal = product.offerPrice * product.quantity;
      cgstSum += (itemTotal * (product.cgst / 100));
      sgstSum += (itemTotal * (product.sgst / 100));
    }

    totalcgst.value = cgstSum;
    totalsgst.value = sgstSum;
    totalTax.value = cgstSum + sgstSum;
  }

  /// ✅ Grand Total (Product + Delivery + Tax)
  double get grandTotal {
    return totalPrice.value + deliveryCharge.value + totalTax.value;
  }
}
