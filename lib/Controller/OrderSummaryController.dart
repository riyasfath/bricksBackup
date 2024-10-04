import 'package:bricksnmix/domain/addressModel.dart';
import 'package:bricksnmix/services/order_summary_services.dart';
import 'package:get/get.dart';

class OrderSummaryController extends GetxController {
  RxBool getSelectedAddressLoading = false.obs;
  var addressList = <AddressModel>[].obs;

  @override
  void onInit() {
    print("-------------- oninit function called---------------");
    getAddresses();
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
}
