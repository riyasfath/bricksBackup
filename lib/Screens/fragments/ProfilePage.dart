import 'package:bricksnmix/Controller/profile_controller/ProfileController.dart';
import 'package:bricksnmix/Controller/auth_controllers/AccessController.dart';
import 'package:bricksnmix/Controller/auth_controllers/LoginController.dart';
import 'package:bricksnmix/Custom_Widget/popups/logout_popup.dart';
import 'package:bricksnmix/Custom_Widget/snackbar/coming_soon_snackbar.dart';
import 'package:bricksnmix/Screens/address/select_address.dart';
import 'package:bricksnmix/Screens/auth/user_auth/login.dart';
import 'package:bricksnmix/Screens/fragments/user_orders.dart';
import 'package:bricksnmix/Screens/profile/about_screen.dart';
import 'package:bricksnmix/Screens/profile/agent_code.dart';
import 'package:bricksnmix/Screens/profile/change_password/email_entry_page.dart';
import 'package:bricksnmix/Screens/profile/coupon/coupons_screen.dart';
import 'package:bricksnmix/Screens/profile/edit_profile/editProfile.dart';
import 'package:bricksnmix/Screens/profile/rate_us_popup.dart';
import 'package:bricksnmix/Screens/profile/settings/settings.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/services/auth_storage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final FlutterSecureStorage storage = const FlutterSecureStorage();
  final ProfileController profileController = Get.put(ProfileController());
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

  @override
  Widget build(BuildContext context) {
    Get.lazyPut(() => LoginController());
    ProfileController profileController = Get.put(ProfileController());
    AccessController accessController = Get.put(AccessController());

    var screenSize = MediaQuery.of(context).size;
    var width = screenSize.width;
    var height = screenSize.height;

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.only(
            left: width * 0.04,
            right: width * 0.04,
            top: width * 0.02,
            bottom: width * 0.04,
          ),
          children: [
            Column(
              children: [
                Obx(
                  () => accessController.profileCompletionStatus.isTrue
                      ? const SizedBox()
                      : InkWell(
                          onTap: () {
                            Get.to(() => const EditProfileScreen());
                          },
                          child: Align(
                            alignment: Alignment.bottomRight,
                            child: Container(
                              height: 20,
                              width: 160,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8.0),
                                border: Border.all(
                                  width: 1,
                                  color: Appcolors.red,
                                  style: BorderStyle.solid,
                                ),
                              ),
                              child: const Center(
                                child: Text(
                                  "Complete Your Profile !",
                                  style: TextStyle(
                                    color: Appcolors.red,
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                ),

                SizedBox(height: height * 0.01),
                Obx(
                  () {
                    if (profileController.simpleUserList.isNotEmpty) {
                      return Column(
                        children: [
                          Text(
                            "Welcome ${profileController.simpleUserList[0].name.toString()}",
                            style: TextStyle(
                              fontSize: width * 0.05,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          ),
                          Text(
                            profileController.simpleUserList[0].mobileNumber
                                .toString(),
                            style: TextStyle(
                              fontSize: width * 0.04,
                              color: Appcolors.black,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            profileController.simpleUserList[0].country
                                .toString(),
                            style: TextStyle(
                              fontSize: width * 0.04,
                              color: Appcolors.black,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      );
                    } else {
                      return const Text(
                        'No profile information available',
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.grey,
                        ),
                      );
                    }
                  },
                ),

                // GetBuilder(
                //   init: ProfileController(),
                //   builder: (controller) {
                //     if (controller.isSimpleProfileLoading.value) {
                //       return const CircularProgressIndicator();
                //     } else if (controller.simpleUserList.isNotEmpty) {
                //       return Column(
                //         children: [
                //           Text(
                //             loginController.checkingIsLoggedIn.value
                //                 ? controller.simpleUserList[0].username
                //                 : controller.simpleUserList[0].email,
                //             style: TextStyle(
                //               fontSize: width * 0.05,
                //               fontWeight: FontWeight.bold,
                //               color: Colors.black,
                //             ),
                //           ),
                //           Text(
                //             controller.simpleUserList[0].mobile,
                //             style: TextStyle(
                //               fontSize: width * 0.04,
                //               color: Appcolors.black,
                //               fontWeight: FontWeight.bold,
                //             ),
                //           ),
                //         ],
                //       );
                //     } else {
                //       return const Text(
                //         'No profile information available',
                //         style: TextStyle(
                //           fontSize: 16,
                //           color: Colors.grey,
                //         ),
                //       );
                //     }
                //   },
                // ),
              ],
            ),
            SizedBox(height: height * 0.02),
            Container(
              decoration: BoxDecoration(
                color: Appcolors.pureWhite,
                borderRadius: BorderRadius.circular(10.0),
                border: Border.all(
                  color: Appcolors.forestGreen,
                  width: 1,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    spreadRadius: 2,
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                children: [
                  buildListTile(
                    iconData: Icons.payment,
                    title: 'Payments',
                    subtitle: 'Transaction history',
                    color: Appcolors.peach,
                    context: context,
                    targetPage: const PaymentsPage(),
                    fieldName: 'payments',
                  ),

                  buildListTile(
                    iconData: Icons.wifi_off,
                    title: 'Offline policies',
                    subtitle: 'Access your policies without internet',
                    color: Appcolors.tealblue,
                    context: context,
                    targetPage: const OfflinePoliciesPage(),
                    fieldName: 'offline_policies',
                  ),
                  buildListTile(
                    iconData: Icons.manage_accounts,
                    title: 'Edit Profile',
                    subtitle: 'Edit User Profile',
                    color: Appcolors.darkBlue,
                    context: context,
                    targetPage: const EditProfileScreen(),
                    fieldName: 'edit_profile',
                  ),
                  buildListTile(
                    iconData: Icons.key_outlined,
                    title: 'Change Password',
                    subtitle: 'Change Password',
                    color: Appcolors.redOrange,
                    context: context,
                    targetPage: const EmailEntryPage(),
                    fieldName: 'change_password',
                  ),
                  buildListTile(
                    iconData: Icons.inventory,
                    title: 'My Orders',
                    subtitle: 'Orders',
                    color: Appcolors.greenishBlue,
                    context: context,
                    targetPage: const UserOrders(),
                    fieldName: 'my_orders',
                  ),

                  buildListTile(
                    iconData: Icons.person_add_alt,
                    title: 'Add address',
                    subtitle: 'Add your address',
                    color: Appcolors.greenish,
                    context: context,
                    targetPage: const AddAddressPage(),
                    fieldName: 'address',
                  ),
                  buildListTile(
                    iconData: Icons.credit_card,
                    title: 'Coupons',
                    subtitle: 'Coupons',
                    color: Appcolors.pinkishRed,
                    context: context,
                    targetPage: const CouponsScreen(),
                    fieldName: 'coupons',
                  ),
                  buildListTile(
                    iconData: Icons.person_3_outlined,
                    title: 'Agent Code',
                    subtitle: 'Agent Code',
                    color: Appcolors.orange,
                    context: context,
                    targetPage: const AgentCodeScreen(),
                    fieldName: 'agentcode',
                  ),
                  buildListTile(
                    iconData: Icons.settings,
                    title: 'Settings',
                    subtitle: 'Settings',
                    color: Appcolors.setting,
                    context: context,
                    targetPage: const SettingsPage(),
                    fieldName: 'setting',
                  ),
                  buildListTile(
                    iconData: Icons.comment,
                    title: 'Communication preferences',
                    subtitle: 'Choose how we communicate with you',
                    color: Appcolors.brightBlue,
                    context: context,
                    targetPage: const CommunicationPreferencesPage(),
                    fieldName: 'communication_preferences',
                  ),
                  // buildListTile(
                  //   iconData: Icons.web_stories,
                  //   title: 'Sell on bricksnmix',
                  //   subtitle: 'Website',
                  //   color: Appcolors.purple,
                  //   context: context,
                  //   targetPage: const Sellonbricksnmix(),
                  //   fieldName: 'sell_on_bricksnmix',
                  // ),
                  // buildListTile(
                  //   iconData: Icons.info_outline,
                  //   title: 'Privacy Policy',
                  //   subtitle: 'Privacy Policy of Bricksnmix',
                  //   color: Appcolors.amber,
                  //   context: context,
                  //   targetPage: const LegalInfoPage(),
                  //   fieldName: 'privacy_policy',
                  // ),
                  // buildListTile(
                  //   iconData: Icons.language,
                  //   title: 'Visit our website',
                  //   subtitle: 'Website',
                  //   color: Appcolors.red,
                  //   context: context,
                  //   targetPage: const VisitWebsitePage(),
                  //   fieldName: 'visit_out_website',
                  // ),
                  buildListTile(
                    iconData: Icons.supervisor_account_outlined,
                    title: 'Register as a seller',
                    subtitle: 'Seller',
                    color: Appcolors.coral,
                    context: context,
                    targetPage: const Registerseller(),
                    fieldName: 'seller',
                  ),
                  buildListTile(
                    iconData: Icons.star_rate_outlined,
                    title: 'Rate us',
                    subtitle: 'How did you like Bricksnmix app',
                    color: Appcolors.yellowish,
                    context: context,
                    targetPage: const RateUsPage(),
                    fieldName: 'rate_us',
                  ),
                ],
              ),
            ),
            SizedBox(height: height * 0.02),
            Column(
              children: [
                // buildListTile(
                //   iconData: Icons.info_outline,
                //   title: 'Privacy Policy',
                //   color: Appcolors.legal,
                //   context: context,
                //   targetPage: const LegalInfoPage(),
                //   fieldName: 'privacy_policy',
                // ),
                buildListTile(
                  iconData: Icons.psychology_alt_outlined,
                  title: 'Legal info',
                  color: Appcolors.legal,
                  context: context,
                  targetPage: const LegalInfoPage(),
                  fieldName: 'Legal_info',
                ),
                buildListTile(
                  iconData: Icons.person_search,
                  title: 'About',
                  color: Appcolors.dark,
                  context: context,
                  targetPage: const AboutScreen(),
                ),
                buildListTile(
                  iconData: Icons.logout,
                  title: loginStatus == true ? 'Logout' : 'Login',
                  color: Appcolors.magenta,
                  context: context,
                  targetPage: const Login(),
                  fieldName: 'auth',
                ),
                Obx(() {
                  return Padding(
                    padding: const EdgeInsets.only(
                      left: 15,
                      top: 5,
                    ),
                    child: Row(
                      children: [
                        Text(
                          "version:  ${profileController.appVersion}",
                          style: const TextStyle(
                            fontSize: 14.0,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  );
                })
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget buildListTile({
    required IconData iconData,
    required String title,
    String? subtitle,
    required Color color,
    required BuildContext context,
    required Widget targetPage,
    String? fieldName,
  }) {
    final AccessController controller = Get.find<AccessController>();
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: color.withOpacity(0.2),
        child: Icon(
          iconData,
          color: color,
        ),
      ),
      title: Text(
        title,
        style: const TextStyle(
          fontSize: 15.0,
          fontWeight: FontWeight.bold,
        ),
      ),
      subtitle: subtitle != null
          ? Text(
              subtitle,
              style: const TextStyle(
                fontSize: 12.0,
                color: Colors.grey,
              ),
            )
          : null,
      trailing: const Icon(
        Icons.arrow_forward_ios,
        color: Colors.green,
      ),
      onTap: () async {
        if (fieldName == 'auth') {
          if (loginStatus == true) {
            showLogoutDialog(
              context,
              onConfirmLogout: () {
                controller.isLogout();
              },
            );
          } else {
            Get.to(() => const Login());
          }
        } else if (fieldName == 'payments') {
          showComingSoonMessage(context); // payment
        } else if (fieldName == 'offline_policies') {
          showComingSoonMessage(context); // offline_policies
        } else if (fieldName == 'edit_profile') {
          profileController.getUserProfile();
          Get.to(
            () => const EditProfileScreen(), //edit profile
          );
        } else if (fieldName == 'change_password') {
          Get.to(() => const EmailEntryPage());
        } else if (fieldName == 'my_orders') {
          if (controller.checkingIsLoggedIn.isTrue) {
            Get.to(() => const UserOrders()); // my order
          } else {
            Get.to(() => const Login());
          }
        } else if (fieldName == 'address') {
          if (controller.checkingIsLoggedIn.isTrue) {
            Get.to(() => const SelectAddress()); // address
          } else {
            Get.to(() => const Login());
          }
        } else if (fieldName == 'coupons') {
          Get.to(() => const CouponsScreen());
        } else if (fieldName == 'agentcode') {
          Get.to(() => const AgentCodeScreen());
        } else if (fieldName == 'setting') {
          Get.to(() => const SettingsPage());
        } else if (fieldName == 'communication_preferences') {
          showComingSoonMessage(context); //communication_preferences
        }
        // else if (fieldName == 'visit_out_website') {
        //   showComingSoonMessage(context);
        // }
        // else if (fieldName == 'privacy_policy') {
        //   final Uri url = Uri.parse('https://bricksnmix-100b2.web.app/');
        //   await _launchUrl(url);
        // } else if (title == 'Sell on bricksnmix') {
        //   final Uri url = Uri.parse('https://www.bricksnmix.com/seller');
        //   await _launchUrl(url);
        // } else if (title == 'Visit our website') {
        //   final Uri url = Uri.parse('https://flutter.dev');
        //   await _launchUrl(url);
        //}
        else if (fieldName == 'seller') {
          final Uri url = Uri.parse('https://www.bricksnmix.com/seller/info');
          await _launchUrl(url);
        } else if (fieldName == 'rate_us') {
          RateUsPopup(
            context,
            onConfirmLogout: () {
              controller.isLogout();
            },
          );
        } else if (fieldName == 'Legal info') {
          final Uri url = Uri.parse('https://bricksnmix-100b2.web.app/');
          await _launchUrl(url);
        } else if (title == 'About') {
          Get.to(() => const AboutScreen());
        }
        //else {
        //   Get.to(targetPage);
        // }
      },
    );
  }

  Future<void> _launchUrl(Uri url) async {
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      throw Exception('Could not launch $url');
    }
  }
}

class PaymentsPage extends StatelessWidget {
  const PaymentsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Payments')),
      body: const Center(child: Text('Payments Page')),
    );
  }
}

class OfflinePoliciesPage extends StatelessWidget {
  const OfflinePoliciesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Offline Policies')),
      body: const Center(
        child: Text('Offline Policies Page'),
      ),
    );
  }
}

class AddAddressPage extends StatelessWidget {
  const AddAddressPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Address')),
      body: const Center(child: Text('Add Address Page')),
    );
  }
}

class CommunicationPreferencesPage extends StatelessWidget {
  const CommunicationPreferencesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Communication Preferences')),
      body: const Center(child: Text('Communication Preferences Page')),
    );
  }
}

class Sellonbricksnmix extends StatelessWidget {
  const Sellonbricksnmix({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sellonbricksnmix')),
      body: const Center(child: Text('Sellonbricksnmix')),
    );
  }
}

class VisitWebsitePage extends StatelessWidget {
  const VisitWebsitePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Visit Website')),
      body: const Center(child: Text('Visit Website Page')),
    );
  }
}

class Registerseller extends StatelessWidget {
  const Registerseller({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Register seller')),
      body: const Center(child: Text('Register as a seller')),
    );
  }
}

class RateUsPage extends StatelessWidget {
  const RateUsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Rate Us')),
      body: const Center(child: Text('Rate Us Page')),
    );
  }
}

class LegalInfoPage extends StatelessWidget {
  const LegalInfoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Legal Info')),
      body: const Center(child: Text('Legal Info Page')),
    );
  }
}

class LogoutPage extends StatelessWidget {
  const LogoutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Logout')),
      body: const Center(child: Text('Logout Page')),
    );
  }
}
