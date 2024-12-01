import 'package:bricksnmix/domain/notificationModel.dart';
import 'package:bricksnmix/services/home_services.dart';
import 'package:get/get.dart';

class NotificationController extends GetxController {
  RxBool isLoading = false.obs;
  var notificationList = <NotificationModel>[].obs;

  @override
  void onInit() {
    getAllNotifcations();
    super.onInit();
  }

  void getAllNotifcations() async {
    try {
      isLoading(true);
      List<NotificationModel> notifications =
          await HomeServices.getAllNotifcations();

      if (notifications.isNotEmpty) {
        notificationList.value = notifications;
      }
    } catch (e) {
      print(e);
    } finally {
      isLoading(false);
    }
  }
}
