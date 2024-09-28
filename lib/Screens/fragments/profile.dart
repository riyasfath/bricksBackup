import 'package:bricksnmix/Bindings/profile_binding.dart';
import 'package:bricksnmix/Controller/LoginController.dart';
import 'package:bricksnmix/Controller/ProfileController.dart';
import 'package:bricksnmix/Custom_Widget/popups/logout_popup.dart';
import 'package:bricksnmix/Screens/edit_profile.dart';
import 'package:bricksnmix/Screens/login.dart';
import 'package:bricksnmix/Widgets/Base_App_Bar.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get/get.dart';
import '../../designs/ResponsiveInfo.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  List<String> arricons = [
    'assets/icons/editprofile.png',
    'assets/icons/faq.png',
    'assets/icons/clanguage.png',
    'assets/icons/settings.png',
    // 'assets/icons/logout.png'
  ];
  final FlutterSecureStorage storage = const FlutterSecureStorage();
  bool isLoggedIn = false;

  List<String> arrmenus = [
    'Edit Profile',
    'FAQ & Questions',
    'Language',
    'Settings',
    // 'Logout'
  ];

  @override
  void initState() {
    super.initState();
    checkLoginStatus();
  }

  Future<void> checkLoginStatus() async {
    String? token = await storage.read(key: 'jwt_token');
    setState(() {
      isLoggedIn = token != null;
    });
  }

  @override
  Widget build(BuildContext context) {
    Get.lazyPut(() => LoginController());
    return Scaffold(
      appBar: BaseAppBar(
        appBar: AppBar(),
        title: const Text("Profile"),
        centerResult: false,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            color: Appcolors.headerLineColor,
            height: 1,
            width: double.infinity,
          ),
          Padding(
            padding: EdgeInsets.all(
              ResponsiveInfo.isMobile(context) ? 15 : 20,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Obx(
                  () {
                    final LoginController controller =
                        Get.find<LoginController>();
                    print(controller.loginResult);
                    return RichText(
                      text: TextSpan(
                        text: "Hey!",
                        style: TextStyle(
                          color: Appcolors.black,
                          fontSize: ResponsiveInfo.isMobile(context) ? 17 : 20,
                        ),
                        children: <TextSpan>[
                          TextSpan(
                            text: '\n${controller.username}',
                            style: const TextStyle(
                              color: Appcolors.red,
                              fontSize: 30,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
                Padding(
                  padding: EdgeInsets.fromLTRB(
                    0,
                    ResponsiveInfo.isMobile(context) ? 10 : 15,
                    0,
                    0,
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        flex: 1,
                        child: Padding(
                          padding: EdgeInsets.all(
                            ResponsiveInfo.isMobile(context) ? 5 : 8,
                          ),
                          child: Container(
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: Appcolors.black,
                              ),
                              borderRadius:
                                  const BorderRadius.all(Radius.circular(10)),
                              color: Colors.transparent,
                            ),
                            width: double.infinity,
                            height: ResponsiveInfo.isMobile(context) ? 50 : 60,
                            child: Row(
                              children: [
                                Expanded(
                                  flex: 1,
                                  child: Icon(
                                    Icons.favorite_border,
                                    color: Appcolors.forestGreen,
                                    size: ResponsiveInfo.isMobile(context)
                                        ? 18
                                        : 24,
                                  ),
                                ),
                                Expanded(
                                  flex: 2,
                                  child: Text(
                                    "Wishlist",
                                    style: TextStyle(
                                      fontSize: ResponsiveInfo.isMobile(context)
                                          ? 14
                                          : 17,
                                      color: Appcolors.forestGreen,
                                    ),
                                  ),
                                )
                              ],
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 1,
                        child: Padding(
                          padding: EdgeInsets.all(
                              ResponsiveInfo.isMobile(context) ? 5 : 8),
                          child: Container(
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: Appcolors.black54,
                              ),
                              borderRadius:
                                  const BorderRadius.all(Radius.circular(10)),
                              color: Appcolors.transparent,
                            ),
                            width: double.infinity,
                            height: ResponsiveInfo.isMobile(context) ? 50 : 60,
                            child: Row(
                              children: [
                                Expanded(
                                  flex: 1,
                                  child: Icon(
                                    Icons.help_sharp,
                                    color: Appcolors.blueaccent,
                                    size: ResponsiveInfo.isMobile(context)
                                        ? 18
                                        : 24,
                                  ),
                                ),
                                Expanded(
                                  flex: 2,
                                  child: Text(
                                    "Help Desk",
                                    style: TextStyle(
                                      fontSize: ResponsiveInfo.isMobile(context)
                                          ? 14
                                          : 17,
                                      color: Appcolors.blueaccent,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.all(
              ResponsiveInfo.isMobile(context) ? 15 : 20,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    "Account Settings",
                    style: TextStyle(
                        fontSize: ResponsiveInfo.isMobile(context) ? 17 : 20,
                        color: Appcolors.black87,
                        fontWeight: FontWeight.bold),
                  ),
                ),
                ListView.builder(
                  itemCount: arrmenus.length,
                  shrinkWrap: true,
                  primary: false,
                  itemBuilder: (BuildContext context, int index) {
                    return GestureDetector(
                      child: ListTile(
                        leading: Image.asset(
                          arricons[index],
                          width: ResponsiveInfo.isMobile(context) ? 25 : 30,
                          height: ResponsiveInfo.isMobile(context) ? 25 : 30,
                        ),
                        title: Text(
                          arrmenus[index],
                          style: TextStyle(
                              fontSize:
                                  ResponsiveInfo.isMobile(context) ? 15 : 17,
                              color: Appcolors.black),
                        ),
                      ),
                      onTap: () async {
                        if (index == 0) {
                          Get.to(
                            () => const EditProfile(),
                            binding: ProfileBinding(),
                          );
                        }
                      },
                    );
                  },
                ),
                Obx(
                  () {
                    final LoginController controller =
                        Get.find<LoginController>();
                    return ListTile(
                      leading: Icon(
                        controller.checkingIsLoggedIn.value
                            ? Icons.logout
                            : Icons.login,
                        color: Colors.black,
                      ),
                      title: Text(
                        controller.checkingIsLoggedIn.value
                            ? 'Logout'
                            : 'Login',
                        style: const TextStyle(
                          fontSize: 17,
                          color: Colors.black,
                        ),
                      ),
                      onTap: () {
                        if (controller.checkingIsLoggedIn.value) {
                          showLogoutDialog(
                            context,
                            onConfirmLogout: () {
                              controller.isLogout();
                            },
                          );
                        } else {
                          // Navigate to login page
                          Get.to(() => const Login());
                        }
                      },
                    );
                  },
                ),

                // Obx(
                //   () => ListTile(
                //     leading: Icon(
                //       profileController.isLoggedIn.value
                //           ? Icons.logout
                //           : Icons.login,
                //       color: Appcolors.black,
                //     ),
                //     title: Text(
                //       profileController.isLoggedIn.value ? 'Logout' : 'Login',
                //       style: TextStyle(
                //         fontSize: ResponsiveInfo.isMobile(context) ? 15 : 17,
                //         color: Colors.black,
                //       ),
                //     ),
                //     onTap: () {
                //       if (profileController.isLoggedIn.value) {
                //         showLogoutDialog(context);
                //       } else {
                //         Get.to(() => const Login());
                //       }
                //     },
                //   ),
                // ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
