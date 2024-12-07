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

              InkWell(
                onTap: () {
                  if (loginController.isLoggedIn.isTrue) {
                    // Handle Sign Out
                    loginController.userLogout();
                  } else {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const Login(),
                      ),
                    );
                  }
                },
                child: Obx(
                  () => Container(
                    height: height * 0.04,
                    width: width * 0.24,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        width: 2,
                        color: loginController.isLoggedIn.isTrue
                            ? Appcolors.red
                            : Appcolors.grey,
                        style: BorderStyle.solid,
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Icon(
                          loginController.isLoggedIn.isTrue
                              ? Icons.logout
                              : Icons.person_add,
                          size: 16,
                          color: loginController.isLoggedIn.isTrue
                              ? Appcolors.red
                              : Appcolors.grey,
                        ),
                        // Image.asset(
                        //   loginController.isLoggedIn.isTrue
                        //       ? Assets
                        //           .homeSigninIconGrey // Replace with your "Sign Out" icon asset
                        //       : Assets.homeSigninIconGrey, // "Sign In" icon
                        //   height: 20,
                        //   width: 20,
                        // ),
                        Text(
                          loginController.isLoggedIn.isTrue
                              ? "SIGN OUT"
                              : "SIGN IN",
                          style: TextStyle(
                            color: loginController.isLoggedIn.isTrue
                                ? Colors.red // Red for "Sign Out" text
                                : Appcolors.grey, // Grey for "Sign In" text
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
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
