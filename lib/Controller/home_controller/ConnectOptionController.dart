import 'package:bricksnmix/domain/connect_option_model.dart';
import 'package:bricksnmix/services/home_services.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

class ConnectOptionController extends GetxController {
  RxBool isLoading = false.obs;
  var connectDataList = <ContactModel>[].obs;

  @override
  void onInit() {
    getContactDetails();
    super.onInit();
  }

  Future<void> getContactDetails() async {
    try {
      isLoading(true);

      List<ContactModel> connectDataItems =
          await HomeServices.getContactDetails();

      if (connectDataItems.isNotEmpty) {
        connectDataList.value = connectDataItems;
      } else {
        connectDataList.clear();
      }
    } catch (e) {
      print(e);
    } finally {
      isLoading(false);
      update();
    }
  }
}
