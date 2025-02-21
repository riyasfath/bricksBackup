import 'package:bricksnmix/Controller/auth_controllers/AccessController.dart';
import 'package:bricksnmix/Controller/home_controller/FastMovingItemsController.dart';
import 'package:bricksnmix/Custom_Widget/popups/logout_popup.dart';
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
  bool? loginStatus;
  @override
  void initState() {
    super.initState();
    checkLoginStatus();
  }

  void checkLoginStatus() async {
    bool status = await getLoginStatus();
    setState(() {
      loginStatus = status;
    });
  }

  bool isExpanded = false;

  void toggleContainer() {
    HapticFeedback.vibrate();

    setState(() {
      isExpanded = !isExpanded;
    });

    if (widget.onExpandToggle != null) {
      widget.onExpandToggle!(isExpanded);
    }
  }

  @override
  Widget build(BuildContext context) {
    // LocationController locationController = Get.put(LocationController());
    final AccessController accessController = Get.find<AccessController>();
    var screenSize = MediaQuery.of(context).size;
    var width = screenSize.width;
    var height = screenSize.height;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            InkWell(
              onTap: () {},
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
            SizedBox(width: width * 0.03,),
            Row(
              children: [
                Image.asset(
                  Assets.indianFlag,
                  height: 20,
                  width: 20,
                ),
                const SizedBox(
                  width: 4,
                ),
                const Text(
                  "Welcome, Nowshad",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ],
        ),
        SizedBox(
          width: width * 0.26,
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
                  height: 18,
                  width: 18,
                ),
              ),
              InkWell(
                onTap: () {
                  if (accessController.checkingIsLoggedIn.isTrue) {
                    Get.to(() => const NotificationScreen());
                  } else {
                    Get.to(() => const Login());
                  }
                },
                child: Image.asset(
                  Assets.whatsappImg,
                  height: 25,
                  width: 25,
                ),
              ),
              // Call Button
              InkWell(
                onTap: toggleContainer,
                child: Image.asset(
                  Assets.homeCallIconGrey,
                  height: 18,
                  width: 18,
                ),
              ),

              InkWell(
                onTap: () {
                  if (loginStatus == true) {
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
                child: Icon(
                  loginStatus == true
                      ? Icons.person_add_alt_1
                      : Icons.person_add_alt_1,
                  size: 22,
                  color: loginStatus == true ? Appcolors.red : Appcolors.grey,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
