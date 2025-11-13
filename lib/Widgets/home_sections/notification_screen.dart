import 'package:bricksnmix/Controller/home_controller/NotificationController.dart';
import 'package:bricksnmix/Screens/OrderFlow/payment_screen.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

const arr = [
  "haiii",
  "this is the description part so, the contents will be large compared to heading. that's why the contents are large",
  "this is the description part so, the contents will be large compared to heading. that's why the contents are large , --- this is the description part so, the contents will be large compared to heading. that's why the contents are large",
  "hello"
];

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final NotificationController notificationController =
        Get.put(NotificationController());

    var screenSize = MediaQuery.of(context).size;
    var width = screenSize.width;
    var height = screenSize.height;
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Get.back();
          },
        ),
        title: const Text(
          'Notification',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          notificationController.getAllNotifcations();
        },
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Obx(() {
            if (notificationController.isLoading.isTrue) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }

            if (notificationController.notificationList.isEmpty) {
              return const Center(
                child: Text(
                  "No Notifications Found",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              );
            }
            return ListView.separated(
              itemBuilder: (context, index) {
                final notification =
                    notificationController.notificationList[index];
                String formattedDate =
                    DateFormat('MMM dd').format(notification.createdAt);
                return GestureDetector(
                  onTap: () async {
                    Get.to(() => const PaymentScreen(
                          totalPrice: 500,
                        ));
                    if (!notification.isRead) {
                      print('Notification tapped: ${notification.id}');
                      await notificationController.markAsRead(notification.id);
                    } else {
                      print('Notification already read: ${notification.id}');
                    }
                  },
                  child: Container(
                    width: width * width,
                    decoration: BoxDecoration(
                      color: notification.isRead
                          ? Appcolors.pureWhite // read
                          : const Color.fromARGB(255, 170, 193, 234), // unread
                      border: Border.all(color: Appcolors.grey),
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.5),
                          spreadRadius: 0,
                          blurRadius: 2,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                notification.heading.length > 21
                                    ? '${notification.heading.substring(0, 21)}...'
                                    : notification.heading,
                                style: const TextStyle(
                                  fontSize: 16,
                                  color: Appcolors.black,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                formattedDate,
                                style: const TextStyle(
                                  color: Appcolors.forestGreen,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: height * 0.01,
                          ),
                          Text(notification.message),
                        ],
                      ),
                    ),
                  ),
                );
              },
              separatorBuilder: (context, index) => SizedBox(
                height: height * 0.02,
              ),
              itemCount: notificationController.notificationList.length,
            );
          }),
        ),
      ),
    );
  }
}
