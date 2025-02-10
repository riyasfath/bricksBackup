import 'package:bricksnmix/Controller/auth_controllers/AccessController.dart';
import 'package:bricksnmix/Controller/auth_controllers/LoginController.dart';
import 'package:bricksnmix/Controller/home_controller/LocationController.dart';
import 'package:bricksnmix/Custom_Widget/popups/logout_popup.dart';
import 'package:bricksnmix/Screens/Seller/add_product.dart';
import 'package:bricksnmix/Screens/auth/user_auth/login.dart';
import 'package:bricksnmix/Widgets/home_sections/notification_screen.dart';
import 'package:bricksnmix/services/auth_storage.dart';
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
    // LocationController locationController = Get.put(LocationController());
    final LoginController loginController = Get.put(LoginController());
    final AccessController accessController = Get.find<AccessController>();
    var screenSize = MediaQuery.of(context).size;
    var width = screenSize.width;
    var height = screenSize.height;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        InkWell(
          onTap: () {
            // Get.to(() => const AddProduct());
          },
          child: CircleAvatar(
            backgroundColor: Appcolors.darkSpringGreen,
            child: Transform.scale(
              scale: 0.8,
              child: Image.asset(
                Assets.assetsYellowlogo,
                fit: BoxFit.cover,
              ),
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
                  if (accessController.checkingIsLoggedIn.isTrue) {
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
                  if (accessController.checkingIsLoggedIn.isTrue) {
                    showLogoutDialog(
                      context,
                      onConfirmLogout: () {
                        accessController.isLogout();
                      },
                    );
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
                        color: accessController.checkingIsLoggedIn.isTrue
                            ? Appcolors.red
                            : Appcolors.grey,
                        style: BorderStyle.solid,
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Icon(
                          accessController.checkingIsLoggedIn.isTrue
                              ? Icons.logout
                              : Icons.person_add,
                          size: 16,
                          color: accessController.checkingIsLoggedIn.isTrue
                              ? Appcolors.red
                              : Appcolors.grey,
                        ),
                        Text(
                          accessController.checkingIsLoggedIn.isTrue
                              ? "SIGN OUT"
                              : "SIGN IN",
                          style: TextStyle(
                            color: accessController.checkingIsLoggedIn.isTrue
                                ? Appcolors.red
                                : Appcolors.grey,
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
