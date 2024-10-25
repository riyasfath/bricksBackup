// import 'package:bricksnmix/Bindings/profile_binding.dart';
// import 'package:bricksnmix/Controller/LoginController.dart';
// import 'package:bricksnmix/Custom_Widget/popups/logout_popup.dart';
// import 'package:bricksnmix/Screens/address/select_address.dart';
// import 'package:bricksnmix/Screens/auth/edit_profile.dart';
// import 'package:bricksnmix/Screens/auth/login.dart';
// import 'package:bricksnmix/generated/appColors.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_secure_storage/flutter_secure_storage.dart';
// import 'package:get/get.dart';
// import 'package:url_launcher/url_launcher.dart';

// class ProfilePage extends StatefulWidget {
//   const ProfilePage({super.key});

//   @override
//   State<ProfilePage> createState() => _ProfilePageState();
// }

// class _ProfilePageState extends State<ProfilePage> {
//   final FlutterSecureStorage storage = const FlutterSecureStorage();
//   bool isLoggedIn = false;

//   @override
//   void initState() {
//     super.initState();
//     checkLoginStatus();
//   }

//   Future<void> checkLoginStatus() async {
//     String? token = await storage.read(key: 'jwt_token');
//     setState(() {
//       isLoggedIn = token != null;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     Get.lazyPut(() => LoginController());
//     var screenSize = MediaQuery.of(context).size;
//     var width = screenSize.width;
//     var height = screenSize.height;

//     return Scaffold(
//       body: SafeArea(
//         child: ListView(
//           padding: EdgeInsets.all(width * 0.04),
//           children: [
//             Column(
//               children: [
//                 SizedBox(height: height * 0.02),
//                 Center(
//                   child: Container(
//                     width: width * 0.3,
//                     height: width * 0.3,
//                     decoration: BoxDecoration(
//                       shape: BoxShape.circle,
//                       border: Border.all(
//                         color: Appcolors.forestGreen,
//                         width: 4.0,
//                       ),
//                     ),
//                     child: CircleAvatar(
//                       backgroundImage: const NetworkImage(
//                           "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSmSRxIG6iRu_clkGk8_1QwzHKAUzgItuvyfw&s"),
//                       radius: (width * 0.3) / 2,
//                     ),
//                   ),
//                 ),
//                 SizedBox(height: height * 0.02),
//                 Text(
//                   'Name',
//                   style: TextStyle(
//                     fontSize: width * 0.05,
//                     fontWeight: FontWeight.bold,
//                     color: Colors.black,
//                   ),
//                 ),
//                 Text(
//                   '9876543210',
//                   style: TextStyle(
//                     fontSize: width * 0.04,
//                     color: Appcolors.black,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//               ],
//             ),
//             SizedBox(height: height * 0.02),
//             Container(
//               decoration: BoxDecoration(
//                 color: Appcolors.pureWhite,
//                 borderRadius: BorderRadius.circular(10.0),
//                 border: Border.all(
//                   color: Appcolors.forestGreen,
//                   width: 1,
//                 ),
//                 boxShadow: [
//                   BoxShadow(
//                     color: Colors.black.withOpacity(0.2),
//                     spreadRadius: 2,
//                     blurRadius: 8,
//                     offset: const Offset(0, 4),
//                   ),
//                 ],
//               ),
//               child: Column(
//                 children: [
//                   buildListTile(
//                     iconData: Icons.edit_document,
//                     title: 'Edit Profile',
//                     subtitle: 'Edit User Profile',
//                     color: Appcolors.red,
//                     context: context,
//                     targetPage: const EditProfile(),
//                     fieldName: 'edit_profile',
//                   ),
//                   buildListTile(
//                     iconData: Icons.payment,
//                     title: 'Payments',
//                     subtitle: 'Transaction history',
//                     color: Appcolors.orange,
//                     context: context,
//                     targetPage: PaymentsPage(),
//                   ),
//                   buildListTile(
//                     iconData: Icons.wifi_off,
//                     title: 'Offline policies',
//                     subtitle: 'Access your policies without internet',
//                     color: Appcolors.lightBlueAccent,
//                     context: context,
//                     targetPage: OfflinePoliciesPage(),
//                   ),
//                   buildListTile(
//                       iconData: Icons.person_add,
//                       title: 'Add address',
//                       subtitle: 'Add your address',
//                       color: Appcolors.green,
//                       context: context,
//                       targetPage: AddAddressPage(),
//                       fieldName: 'address'),
//                   buildListTile(
//                     iconData: Icons.message,
//                     title: 'Communication preferences',
//                     subtitle: 'Choose how we communicate with you',
//                     color: Appcolors.blueAccent,
//                     context: context,
//                     targetPage: CommunicationPreferencesPage(),
//                   ),
//                   buildListTile(
//                     iconData: Icons.web_stories,
//                     title: 'Sell on bricksnmix',
//                     subtitle: 'Website',
//                     color: Appcolors.purple,
//                     context: context,
//                     targetPage: Sellonbricksnmix(),
//                   ),
//                   buildListTile(
//                     iconData: Icons.language,
//                     title: 'Visit our website',
//                     subtitle: 'Website',
//                     color: Appcolors.red,
//                     context: context,
//                     targetPage: VisitWebsitePage(),
//                   ),
//                   buildListTile(
//                     iconData: Icons.star_rate_outlined,
//                     title: 'Rate us',
//                     subtitle: 'How did you like Bricksnmix app',
//                     color: Appcolors.amber,
//                     context: context,
//                     targetPage: RateUsPage(),
//                   ),
//                 ],
//               ),
//             ),
//             SizedBox(height: height * 0.02),
//             Column(
//               children: [
//                 buildListTile(
//                   iconData: Icons.info_outline,
//                   title: 'Legal info',
//                   color: Appcolors.legal,
//                   context: context,
//                   targetPage: LegalInfoPage(),
//                 ),
//                 buildListTile(
//                   iconData: Icons.person_search_rounded,
//                   title: 'About',
//                   color: Appcolors.black,
//                   context: context,
//                   targetPage: AboutPage(),
//                 ),
//                 Obx(
//                   () {
//                     final LoginController controller =
//                         Get.find<LoginController>();
//                     return buildListTile(
//                       iconData: Icons.logout,
//                       title: controller.checkingIsLoggedIn.value
//                           ? 'Logout'
//                           : 'Login',
//                       color: Appcolors.pinkrose,
//                       context: context,
//                       targetPage: const Login(),
//                       fieldName: 'auth',
//                     );
//                   },
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget buildListTile({
//     required IconData iconData,
//     required String title,
//     String? subtitle,
//     required Color color,
//     required BuildContext context,
//     required Widget targetPage,
//     String? fieldName,
//   }) {
//     final LoginController controller = Get.find<LoginController>();
//     return ListTile(
//       leading: CircleAvatar(
//         backgroundColor: color.withOpacity(0.2),
//         child: Icon(
//           iconData,
//           color: color,
//         ),
//       ),
//       title: Text(
//         title,
//         style: const TextStyle(
//           fontSize: 15.0,
//           fontWeight: FontWeight.bold,
//         ),
//       ),
//       subtitle: subtitle != null
//           ? Text(
//               subtitle,
//               style: const TextStyle(
//                 fontSize: 12.0,
//                 color: Colors.grey,
//               ),
//             )
//           : null,
//       trailing: const Icon(
//         Icons.arrow_forward_ios,
//         color: Colors.green,
//       ),
//       onTap: () {
//         if (fieldName == 'auth') {
//           if (controller.checkingIsLoggedIn.value) {
//             showLogoutDialog(
//               context,
//               onConfirmLogout: () {
//                 controller.isLogout();
//               },
//             );
//           } else {
//             Get.to(() => const Login());
//           }
//         } else if (fieldName == 'edit_profile') {
//           Get.to(
//             () => const EditProfile(),
//             binding: ProfileBinding(),
//           );
//         } else if (fieldName == 'address') {
//           if (controller.checkingIsLoggedIn.isTrue) {
//             Get.to(() => const SelectAddress());
//           } else {
//             Get.to(() => const Login());
//           }
//         } else if (title == 'Sell on bricksnmix') {
//           showModalBottomSheet(
//             context: context,
//             builder: (context) {
//               return Container(
//                 padding: const EdgeInsets.all(10),
//                 height: 200,
//                 child: Column(
//                   children: [
//                     Text(
//                       'Open with:',
//                       style: TextStyle(
//                         fontSize: 18,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                     const SizedBox(height: 20),
//                     ListTile(
//                       title: const Text('Google Chrome'),
//                       onTap: () async {
//                         final Uri url = Uri.parse('https://www.google.com');
//                         try {
//                           if (await canLaunchUrl(url)) {
//                             await launchUrl(url,
//                                 mode: LaunchMode.externalApplication);
//                           } else {
//                             throw 'Could not launch';
//                           }
//                         } catch (e) {
//                           print(e);
//                           Get.snackbar('Error', 'Could not launch the URL.');
//                         }
//                       },
//                     ),
//                     ListTile(
//                       title: const Text('Flutter.dev'),
//                       onTap: () async {
//                         final Uri url = Uri.parse('https://flutter.dev');
//                         try {
//                           if (await canLaunchUrl(url)) {
//                             await launchUrl(url,
//                                 mode: LaunchMode.externalApplication);
//                           } else {
//                             throw 'Could not launch';
//                           }
//                         } catch (e) {
//                           print(e);
//                           Get.snackbar('Error', 'Could not launch the URL');
//                         }
//                       },
//                     ),
//                   ],
//                 ),
//               );
//             },
//           );
//         } else if (title == 'Visit our website') {
//           showModalBottomSheet(
//             context: context,
//             builder: (context) {
//               return Container(
//                 padding: const EdgeInsets.all(20),
//                 height: 200,
//                 child: Column(
//                   children: [
//                     Text(
//                       'Open with:',
//                       style: TextStyle(
//                         fontSize: 18,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                     const SizedBox(height: 20),
//                     ListTile(
//                       title: const Text('Google Chrome'),
//                       onTap: () async {
//                         final Uri url = Uri.parse('https://www.google.com');
//                         try {
//                           if (await canLaunchUrl(url)) {
//                             await launchUrl(url,
//                                 mode: LaunchMode.externalApplication);
//                           } else {
//                             throw 'Could not launch';
//                           }
//                         } catch (e) {
//                           print(e);
//                           Get.snackbar('Error', 'Could not launch the URL');
//                         }
//                       },
//                     ),
//                     ListTile(
//                       title: const Text('Flutter.dev'),
//                       onTap: () async {
//                         final Uri url = Uri.parse('https://flutter.dev');
//                         try {
//                           if (await canLaunchUrl(url)) {
//                             await launchUrl(url,
//                                 mode: LaunchMode.externalApplication);
//                           } else {
//                             throw 'Could not launch ';
//                           }
//                         } catch (e) {
//                           print(e);
//                           Get.snackbar('Error', 'Could not launch the URL: ');
//                         }
//                       },
//                     ),
//                   ],
//                 ),
//               );
//             },
//           );
//         }
//         // else {
//         //   Get.to(targetPage);
//         // }
//       },
//     );
//   }
// }
import 'package:bricksnmix/Bindings/profile_binding.dart';
import 'package:bricksnmix/Controller/LoginController.dart';
import 'package:bricksnmix/Custom_Widget/popups/logout_popup.dart';
import 'package:bricksnmix/Screens/address/select_address.dart';
import 'package:bricksnmix/Screens/auth/edit_profile.dart';
import 'package:bricksnmix/Screens/auth/login.dart';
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
                Text(
                  'Name',
                  style: TextStyle(
                    fontSize: width * 0.05,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                Text(
                  '9876543210',
                  style: TextStyle(
                    fontSize: width * 0.04,
                    color: Appcolors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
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
                    targetPage: PaymentsPage(),
                  ),
                  buildListTile(
                    iconData: Icons.wifi_off,
                    title: 'Offline policies',
                    subtitle: 'Access your policies without internet',
                    color: Appcolors.lightBlueAccent,
                    context: context,
                    targetPage: OfflinePoliciesPage(),
                  ),
                  buildListTile(
                      iconData: Icons.person_add,
                      title: 'Add address',
                      subtitle: 'Add your address',
                      color: Appcolors.green,
                      context: context,
                      targetPage: AddAddressPage(),
                      fieldName: 'address'),
                  buildListTile(
                    iconData: Icons.message,
                    title: 'Communication preferences',
                    subtitle: 'Choose how we communicate with you',
                    color: Appcolors.blueAccent,
                    context: context,
                    targetPage: CommunicationPreferencesPage(),
                  ),
                  buildListTile(
                    iconData: Icons.web_stories,
                    title: 'Sell on bricksnmix',
                    subtitle: 'Website',
                    color: Appcolors.purple,
                    context: context,
                    targetPage: Sellonbricksnmix(),
                  ),
                  buildListTile(
                    iconData: Icons.language,
                    title: 'Visit our website',
                    subtitle: 'Website',
                    color: Appcolors.red,
                    context: context,
                    targetPage: VisitWebsitePage(),
                  ),
                  buildListTile(
                    iconData: Icons.star_rate_outlined,
                    title: 'Rate us',
                    subtitle: 'How did you like Bricksnmix app',
                    color: Appcolors.amber,
                    context: context,
                    targetPage: RateUsPage(),
                  ),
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
                  targetPage: LegalInfoPage(),
                ),
                buildListTile(
                  iconData: Icons.person_search_rounded,
                  title: 'About',
                  color: Appcolors.black,
                  context: context,
                  targetPage: AboutPage(),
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
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Payments')),
      body: Center(child: Text('Payments Page')),
    );
  }
}

class OfflinePoliciesPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Offline Policies')),
      body: Center(child: Text('Offline Policies Page')),
    );
  }
}

class AddAddressPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Add Address')),
      body: Center(child: Text('Add Address Page')),
    );
  }
}

class CommunicationPreferencesPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Communication Preferences')),
      body: Center(child: Text('Communication Preferences Page')),
    );
  }
}

class Sellonbricksnmix extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Sellonbricksnmix')),
      body: Center(child: Text('Sellonbricksnmix')),
    );
  }
}

class VisitWebsitePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Visit Website')),
      body: Center(child: Text('Visit Website Page')),
    );
  }
}

class RateUsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Rate Us')),
      body: Center(child: Text('Rate Us Page')),
    );
  }
}

class LegalInfoPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Legal Info')),
      body: Center(child: Text('Legal Info Page')),
    );
  }
}

class AboutPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('About')),
      body: Center(child: Text('About Page')),
    );
  }
}

class LogoutPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Logout')),
      body: Center(child: Text('Logout Page')),
    );
  }
}
