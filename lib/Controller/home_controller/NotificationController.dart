import 'package:bricksnmix/Screens/OrderFlow/payment_screen.dart';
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

  Future<void> markAsRead(int notificationId) async {
    try {
      bool isSuccess =
          await HomeServices.markNotificationAsRead(notificationId);

      if (isSuccess) {
        // Update notification locally
        var notification =
            notificationList.firstWhere((n) => n.id == notificationId);
        notification.isRead = true;
        notificationList.refresh();
        print('Notification marked as read successfully'); // Debug log
      } else {
        print('Failed to mark notification as read'); // Debug log
      }
    } catch (e) {
      print('Error marking notification as read: $e'); // Debug log
    }
  }
}
