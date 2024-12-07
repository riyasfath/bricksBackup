import 'package:bricksnmix/Controller/LoginController.dart';
import 'package:bricksnmix/Screens/auth/login.dart';
import 'package:bricksnmix/Widgets/home_sections/notification_screen.dart';
import 'package:bricksnmix/utils/notifications/notification.dart';
import 'package:flutter/material.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class AppBarWidget extends StatefulWidget {
  final Function(bool)? onExpandToggle;

  const AppBarWidget({super.key, this.onExpandToggle});

  @override
  State<AppBarWidget> createState() => _AppBarWidgetState();
}

class _AppBarWidgetState extends State<AppBarWidget> {
  bool isExpanded = false;

  void toggleContainer() {
    HapticFeedback.vibrate();

    setState(() {
      isExpanded = !isExpanded;
    });

    // Notify the Dashboard about the expansion
    if (widget.onExpandToggle != null) {
      widget.onExpandToggle!(isExpanded);
    }
  }

  @override
  Widget build(BuildContext context) {
    final LoginController loginController = Get.put(LoginController());
    var screenSize = MediaQuery.of(context).size;
    var width = screenSize.width;
    var height = screenSize.height;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        InkWell(
          onTap: () {
            showNotification();
          },
          child: const CircleAvatar(
            foregroundImage: AssetImage(
              Assets.logo,
            ),
          ),
        ),
        SizedBox(
          width: width * 0.4,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Notification
              InkWell(
                onTap: () {
                  if (loginController.isLoggedIn.isTrue) {
                    Get.to(() => const NotificationScreen());
                  } else {
                    Get.to(() => const Login());
                  }
                },
                child: Image.asset(
                  Assets.notificationIconGrey,
                  height: 20,
                  width: 20,
                ),
              ),
              // Call Button
              InkWell(
                onTap: toggleContainer,
                child: Image.asset(
                  Assets.homeCallIconGrey,
                  height: 20,
                  width: 20,
                ),
              ),
              // Sign in Button
              InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const Login(),
                    ),
                  );
                },
                child: Container(
                  height: height * 0.04,
                  width: width * 0.24,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      width: 2,
                      color: Appcolors.grey,
                      style: BorderStyle.solid,
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Image.asset(
                        Assets.homeSigninIconGrey,
                        height: 20,
                        width: 20,
                      ),
                      const Text(
                        "SIGN IN",
                        style: TextStyle(
                          color: Appcolors.grey,
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
