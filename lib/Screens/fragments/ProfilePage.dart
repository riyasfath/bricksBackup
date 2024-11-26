import 'package:bricksnmix/Bindings/profile_binding.dart';
import 'package:bricksnmix/Controller/LoginController.dart';
import 'package:bricksnmix/Controller/ProfileController.dart';
import 'package:bricksnmix/Custom_Widget/popups/logout_popup.dart';
import 'package:bricksnmix/Screens/address/select_address.dart';
import 'package:bricksnmix/Screens/auth/edit_profile.dart';
import 'package:bricksnmix/Screens/auth/login.dart';
import 'package:bricksnmix/Screens/profile/rate_us_popup.dart';
import 'package:bricksnmix/generated/appColors.dart';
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
  bool isLoggedIn = false;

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
    ProfileController profileController = Get.put(ProfileController());

    var screenSize = MediaQuery.of(context).size;
    var width = screenSize.width;
    var height = screenSize.height;

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.all(width * 0.04),
          children: [
            Column(
              children: [
                SizedBox(height: height * 0.02),
                Center(
                  child: Container(
                    width: width * 0.3,
                    height: width * 0.3,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Appcolors.forestGreen,
                        width: 4.0,
                      ),
                    ),
                    child: CircleAvatar(
                      backgroundImage: const NetworkImage(
                          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSmSRxIG6iRu_clkGk8_1QwzHKAUzgItuvyfw&s"),
                      radius: (width * 0.3) / 2,
                    ),
                  ),
                ),
                SizedBox(height: height * 0.02),
                Obx(() {
                  if (profileController.isSimpleProfileLoading.value) {
                    return const CircularProgressIndicator();
                  } else if (profileController.simpleUserList.isNotEmpty) {
                    print(
                        "Email: ${profileController.simpleUserList[0].email}");
                    print(
                        "Mobile: ${profileController.simpleUserList[0].mobile}");
                    return Column(
                      children: [
                        Text(
                          profileController.simpleUserList[0].email,
                          style: TextStyle(
                            fontSize: width * 0.05,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                        Text(
                          profileController.simpleUserList[0].mobile,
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
                }),
              ],
            ),
            //     Obx(() {
            //       if (profileController.isLoading.value) {
            //         return const CircularProgressIndicator();
            //       } else if (profileController.userList.isNotEmpty) {
            //         print("Email: ${profileController.userList[0].email}");
            //         print("Mobile: ${profileController.userList[0].mobile}");
            //         return Column(
            //           children: [
            //             Text(
            //               profileController.userList[0].email ??
            //                   "Email not available",
            //               style: TextStyle(
            //                 fontSize: width * 0.05,
            //                 fontWeight: FontWeight.bold,
            //                 color: Colors.black,
            //               ),
            //             ),
            //             Text(
            //               profileController.userList[0].mobile ??
            //                   "Mobile number not available",
            //               style: TextStyle(
            //                 fontSize: width * 0.04,
            //                 color: Appcolors.black,
            //                 fontWeight: FontWeight.bold,
            //               ),
            //             ),
            //           ],
            //         );
            //       } else {
            //         return const Text(
            //           'No profile information available',
            //           style: TextStyle(
            //             fontSize: 16,
            //             color: Colors.grey,
            //           ),
            //         );
            //       }
            //     }),
            //   ],
            // ),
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
                    iconData: Icons.edit_document,
                    title: 'Edit Profile',
                    subtitle: 'Edit User Profile',
                    color: Appcolors.red,
                    context: context,
                    targetPage: const EditProfile(),
                    fieldName: 'edit_profile',
                  ),
                  buildListTile(
                    iconData: Icons.payment,
                    title: 'Payments',
                    subtitle: 'Transaction history',
                    color: Appcolors.orange,
                    context: context,
                    targetPage: const PaymentsPage(),
                  ),
                  buildListTile(
                    iconData: Icons.wifi_off,
                    title: 'Offline policies',
                    subtitle: 'Access your policies without internet',
                    color: Appcolors.lightBlueAccent,
                    context: context,
                    targetPage: const OfflinePoliciesPage(),
                  ),
                  buildListTile(
                    iconData: Icons.person_add,
                    title: 'Add address',
                    subtitle: 'Add your address',
                    color: Appcolors.green,
                    context: context,
                    targetPage: const AddAddressPage(),
                    fieldName: 'address',
                  ),
                  buildListTile(
                    iconData: Icons.message,
                    title: 'Communication preferences',
                    subtitle: 'Choose how we communicate with you',
                    color: Appcolors.blueAccent,
                    context: context,
                    targetPage: const CommunicationPreferencesPage(),
                  ),
                  buildListTile(
                    iconData: Icons.web_stories,
                    title: 'Sell on bricksnmix',
                    subtitle: 'Website',
                    color: Appcolors.purple,
                    context: context,
                    targetPage: const Sellonbricksnmix(),
                  ),
                  buildListTile(
                    iconData: Icons.language,
                    title: 'Visit our website',
                    subtitle: 'Website',
                    color: Appcolors.red,
                    context: context,
                    targetPage: const VisitWebsitePage(),
                  ),
                  buildListTile(
                      iconData: Icons.star_rate_outlined,
                      title: 'Rate us',
                      subtitle: 'How did you like Bricksnmix app',
                      color: Appcolors.amber,
                      context: context,
                      targetPage: const RateUsPage(),
                      fieldName: 'rate_us'),
                ],
              ),
            ),
            SizedBox(height: height * 0.02),
            Column(
              children: [
                buildListTile(
                  iconData: Icons.info_outline,
                  title: 'Legal info',
                  color: Appcolors.legal,
                  context: context,
                  targetPage: const LegalInfoPage(),
                ),
                buildListTile(
                  iconData: Icons.person_search_rounded,
                  title: 'About',
                  color: Appcolors.black,
                  context: context,
                  targetPage: const AboutPage(),
                ),
                Obx(
                  () {
                    final LoginController controller =
                        Get.find<LoginController>();
                    return buildListTile(
                      iconData: Icons.logout,
                      title: controller.checkingIsLoggedIn.value
                          ? 'Logout'
                          : 'Login',
                      color: Appcolors.pinkrose,
                      context: context,
                      targetPage: const Login(),
                      fieldName: 'auth',
                    );
                  },
                ),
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
    final LoginController controller = Get.find<LoginController>();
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
          if (controller.checkingIsLoggedIn.value) {
            showLogoutDialog(
              context,
              onConfirmLogout: () {
                controller.isLogout();
              },
            );
          } else {
            Get.to(() => const Login());
          }
        } else if (fieldName == 'edit_profile') {
          Get.to(
            () => const EditProfile(),
            binding: ProfileBinding(),
          );
        } else if (fieldName == 'address') {
          if (controller.checkingIsLoggedIn.isTrue) {
            Get.to(() => const SelectAddress());
          } else {
            Get.to(() => const Login());
          }
        } else if (title == 'Sell on bricksnmix') {
          final Uri url = Uri.parse('https://google.com');
          await _launchUrl(url);
        } else if (title == 'Visit our website') {
          final Uri url = Uri.parse('https://flutter.dev');
          await _launchUrl(url);
        } else if (fieldName == 'rate_us') {
          RateUsPopup(
            context,
            onConfirmLogout: () {
              controller.isLogout();
            },
          );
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

// Your existing pages remain unchanged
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

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('About')),
      body: const Center(child: Text('About Page')),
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
