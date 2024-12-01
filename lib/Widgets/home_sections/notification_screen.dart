import 'package:bricksnmix/Controller/home_controller/NotificationController.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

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
          child: GetBuilder(
            init: NotificationController(),
            builder: (controller) {
              return Obx(
                () {
                  if (controller.isLoading.isTrue) {
                    return const Center(
                      child: CircularProgressIndicator(),
                    );
                  }

                  if (controller.notificationList.isEmpty) {
                    return const Expanded(
                      child: Center(
                        child: Text(
                          "No Notifications Found",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    );
                  } else {
                    return ListView.separated(
                      itemBuilder: (context, index) {
                        return Container(
                          width: width * width,
                          decoration: BoxDecoration(
                            color: Appcolors.pureWhite,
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
                                const Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      "heading section",
                                      style: TextStyle(
                                        fontSize: 16,
                                        color: Appcolors.black,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Text(
                                      "Dec 01",
                                      style: TextStyle(
                                        color: Appcolors.forestGreen,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    )
                                  ],
                                ),
                                SizedBox(
                                  height: height * 0.01,
                                ),
                                Text(controller.notificationList[index].message)
                              ],
                            ),
                          ),
                        );
                      },
                      separatorBuilder: (context, index) => SizedBox(
                        height: height * 0.02,
                      ),
                      itemCount: controller.notificationList.length,
                    );
                  }
                },
              );
            },
          ),
        ),
      ),
    );
  }
}
