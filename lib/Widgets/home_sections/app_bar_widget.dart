import 'package:bricksnmix/Controller/profile_controller/ProfileController.dart';
import 'package:bricksnmix/Controller/auth_controllers/AccessController.dart';
import 'package:bricksnmix/Controller/home_controller/ConnectOptionController.dart';
import 'package:bricksnmix/Custom_Widget/popups/logout_popup.dart';
import 'package:bricksnmix/Screens/auth/user_auth/login.dart';
import 'package:bricksnmix/Screens/auth/user_login/Animated_Login.dart';
import 'package:bricksnmix/Screens/auth/user_login/sign_in.dart';
import 'package:bricksnmix/Screens/profile/settings/settings.dart';
import 'package:bricksnmix/Widgets/home_sections/notification_screen.dart';
import 'package:bricksnmix/domain/connect_option_model.dart';
import 'package:bricksnmix/services/auth_storage.dart';
import 'package:bricksnmix/utils/call_and_message/whatsapp_service.dart';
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
  final connectOptionController = Get.put(ConnectOptionController());
  bool? loginStatus;
  @override
  void initState() {
    super.initState();
    checkLoginStatus();
    connectOptionController.getContactDetails();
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
    final connectOptionController = Get.put(ConnectOptionController());
    ProfileController profileController = Get.put(ProfileController());
    var screenSize = MediaQuery.of(context).size;
    var width = screenSize.width;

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
            SizedBox(
              width: width * 0.03,
            ),
            loginStatus == true
                ? Row(
                    children: [
                      Obx(() {
                        return accessController.selectedFlag.value.isNotEmpty
                            ? InkWell(
                              onTap: () {
                                showCountryDropdown();
                              },
                              child: Image.asset(
                                  accessController.selectedFlag.value,
                                  height: 25,
                                  width: 40,
                                  fit: BoxFit.cover,
                                ),
                            )
                            : const SizedBox(); // Hide if no flag selected
                      }),
                      const SizedBox(
                        width: 4,
                      ),
                      const Text(
                        "Welcome, ",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Obx(() {
                        if (profileController.simpleUserList.isNotEmpty) {
                          return Text(
                            profileController.simpleUserList[0].name.toString(),
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          );
                        } else {
                          return const SizedBox();
                        }
                      })
                    ],
                  )
                : const SizedBox()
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
                    Get.to(() => const SemiLogin());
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
                  ContactModel contact = connectOptionController.connectDataList
                      .firstWhere((element) => element.purpose == "whatsapp");

                  if (contact != null) {
                    whatsapp(contact.phoneNumber);
                  } else {
                    print("No contact found for the given purpose.");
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
                    Get.offAll(() => const SemiLogin());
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
