import 'package:bricksnmix/domain/addressModel.dart';
import 'package:bricksnmix/services/order_services.dart';
import 'package:get/get.dart';

class OrderController extends GetxController {
  var allOrderList = <AddressModel>[].obs;
  RxBool isLoading = false.obs;

  @override
  void onInit() {
    getAllOrder();
    super.onInit();
  }

  Future<void> getAllOrder() async {
    try {
      isLoading(true);
      List<AddressModel> addressItems = await OrderServices.getAllOrder();
      if (addressItems != null && addressItems.isNotEmpty) {
        allOrderList.value = addressItems;
      } else {
        allOrderList.clear();
      }
    } catch (e) {
      print(e);
    } finally {
      isLoading(false);
    }
  }
}
