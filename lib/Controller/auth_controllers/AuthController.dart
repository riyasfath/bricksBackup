// import 'package:bricksnmix/Controller/CartController.dart';
// import 'package:bricksnmix/Controller/auth_controllers/AccessController.dart';
// import 'package:bricksnmix/Screens/Home.dart';
// import 'package:bricksnmix/Screens/auth/otp_login/Name_Screen.dart';
// import 'package:bricksnmix/Screens/auth/user_login/OTP_verify.dart';

// import 'package:bricksnmix/generated/appColors.dart';
// import 'package:bricksnmix/services/user_services.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';

// class AuthController extends GetxController {
//   RxBool isEmailLoading = false.obs;
//   RxBool isOtpLoading = false.obs;
//   RxBool isNameLoading = false.obs;

//   Future<void> postEmailLogin(pEmailId, BuildContext context) async {
//     try {
//       isEmailLoading(true);
//       String? errorMessage = await UserService.requestEmailLogin(pEmailId);

//       if (errorMessage == null) {
//         if (context.mounted) {
//           ScaffoldMessenger.of(context).showSnackBar(
//             const SnackBar(
//               content: Text("Otp has sent to your email id"),
//             ),
//           );
//         }
//         Get.to(() => UpiNumberInputScreen(
//               enteredEmailId: pEmailId,
//             ));
//         // Get.to(() => SemiOTP(
//         //       enteredEmailId: pEmailId,
//         //     ));
//         // Get.to(() => AnimatedSemiOTP(
//         //       enteredEmailId: pEmailId,
//         //     ));
//       } else {
//         Get.snackbar(
//           'Error',
//           errorMessage,
//           backgroundColor: Appcolors.red,
//           colorText: Appcolors.white,
//         );
//       }
//     } catch (e) {
//       Get.snackbar(
//         'Error',
//         'email validation failed',
//         backgroundColor: Appcolors.red,
//         colorText: Appcolors.white,
//       );
//     } finally {
//       isEmailLoading(false);
//     }
//   }

//   Future<void> sendOtpForLogin(
//     String pEmailId,
//     String pOtp,
//     BuildContext context,
//   ) async {
//     final AccessController accessController = Get.find<AccessController>();
//     final CartController cartController = Get.find<CartController>();
//     try {
//       isOtpLoading(true);
//       String? response = await UserService.sendOtpForLogin(
//         pEmailId,
//         pOtp,
//         accessController,
//         cartController,
//       );

//       if (response == null) {
//         if (context.mounted) {
//           ScaffoldMessenger.of(context).showSnackBar(
//             const SnackBar(
//               content: Text("OTP verified successfully"),
//             ),
//           );
//         }
//         Get.to(() => NameScreen(enteredEmailId: pEmailId));
//       } else if (!response.startsWith("Error:")) {
//         if (context.mounted) {
//           ScaffoldMessenger.of(context).showSnackBar(
//             const SnackBar(
//               content: Text("OTP verified successfully"),
//             ),
//           );
//         }
//         Get.offAll(() => const HomeScreen());
//       } else {
//         if (context.mounted) {
//           ScaffoldMessenger.of(context).showSnackBar(
//             SnackBar(
//               content: Text(response),
//               backgroundColor: Colors.red,
//             ),
//           );
//         }
//       }
//     } catch (e) {
//       Get.snackbar(
//         'Error',
//         'OTP validation Failed',
//         backgroundColor: Appcolors.red,
//         colorText: Appcolors.white,
//       );
//     } finally {
//       isOtpLoading(false);
//     }
//   }

//   Future<void> addNameForLogin(
//     emailId,
//     firstName,
//     BuildContext context,
//   ) async {
//     final AccessController accessController = Get.find<AccessController>();
//     try {
//       isNameLoading(true);
//       String? errorMessage = await UserService.addNameForLogin(
//         emailId,
//         firstName,
//         accessController,
//       );

//       if (errorMessage == null) {
//         if (context.mounted) {
//           ScaffoldMessenger.of(context).showSnackBar(
//             const SnackBar(
//               content: Text("Name Added Successfully"),
//             ),
//           );
//         }
//         Get.offAll(() => const HomeScreen());
//       } else {
//         Get.snackbar(
//           'Error',
//           errorMessage,
//           backgroundColor: Appcolors.red,
//           colorText: Appcolors.white,
//         );
//       }
//     } catch (e) {
//       Get.snackbar(
//         'Error',
//         'Name added failed',
//         backgroundColor: Appcolors.red,
//         colorText: Appcolors.white,
//       );
//     } finally {
//       isNameLoading(false);
//     }
//   }
// }
import 'package:bricksnmix/Controller/CartController.dart';
import 'package:bricksnmix/Controller/auth_controllers/AccessController.dart';
import 'package:bricksnmix/Screens/Home.dart';
import 'package:bricksnmix/Screens/auth/otp_login/Name_Screen.dart';
import 'package:bricksnmix/Screens/auth/user_login/OTP_verify.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/services/user_services.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AuthController extends GetxController {
  RxBool isEmailLoading = false.obs;
  RxBool isOtpLoading = false.obs;
  RxBool isNameLoading = false.obs;

  // 🔄 NEW: Store login state for OTP verification
  RxString loginIdentifier = ''.obs;
  RxString loginType = ''.obs; // 'mobile' or 'email'

  // 🔄 UPDATED: Unified Phone/Email login
  Future<void> postEmailLogin(
      String identifier,
      String type, // 'mobile' or 'email'
      BuildContext context) async {
    try {
      isEmailLoading(true);

      print("🔄 Requesting OTP for $type: $identifier");
      String? errorMessage =
          await UserService.requestUnifiedOtpLogin(identifier.trim(), type);

      if (errorMessage == null) {
        // ✅ Store identifier & type for OTP verification
        loginIdentifier.value = identifier.trim();
        loginType.value = type;

        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                  'OTP sent to your ${type == "mobile" ? "phone" : "email"}'),
              backgroundColor: Colors.green,
            ),
          );
        }

        // ✅ FIXED: Correct constructor with identifier + type
        Get.to(() => UpiNumberInputScreen(
              identifier: identifier.trim(), // ✅ NEW param
              type: type, // ✅ NEW param
            ));
      } else {
        if (context.mounted) {
          Get.snackbar(
            'Error',
            errorMessage,
            backgroundColor: Appcolors.red,
            colorText: Appcolors.white,
          );
        }
      }
    } catch (e) {
      print("❌ postEmailLogin error: $e");
      if (context.mounted) {
        Get.snackbar(
          'Error',
          'Request failed. Please try again.',
          backgroundColor: Appcolors.red,
          colorText: Appcolors.white,
        );
      }
    } finally {
      isEmailLoading(false);
    }
  }

  // 🔄 UPDATED: Simplified OTP verification
  Future<void> sendOtpForLogin(
    String pOtp,
    BuildContext context,
  ) async {
    final AccessController accessController = Get.find<AccessController>();
    final CartController cartController = Get.find<CartController>();

    // Validate stored state
    if (loginIdentifier.isEmpty || loginType.isEmpty) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Session expired. Please request OTP again."),
            backgroundColor: Colors.red,
          ),
        );
      }
      return;
    }

    try {
      isOtpLoading(true);

      print(
          "🔍 Verifying OTP for ${loginType.value}: ${loginIdentifier.value}");
      String? response = await UserService.verifyUnifiedOtpLogin(
        loginIdentifier.value,
        loginType.value,
        pOtp,
        accessController,
        cartController,
      );

      if (response == null) {
        // ✅ Full login success
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("Login successful!"),
              backgroundColor: Colors.green,
            ),
          );
        }
        Get.offAll(() => const HomeScreen());
      } else if (!response.startsWith("Error:")) {
        // Profile incomplete - go to NameScreen
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("Profile setup required"),
              backgroundColor: Colors.orange,
            ),
          );
        }
        Get.to(() => NameScreen(enteredEmailId: loginIdentifier.value));
      } else {
        // ❌ OTP wrong
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(response.replaceFirst("Error: ", "")),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    } catch (e) {
      print("❌ sendOtpForLogin error: $e");
      if (context.mounted) {
        Get.snackbar(
          'Error',
          'OTP verification failed. Please try again.',
          backgroundColor: Appcolors.red,
          colorText: Appcolors.white,
        );
      }
    } finally {
      isOtpLoading(false);
    }
  }

  // ✅ UNCHANGED: Name addition
  Future<void> addNameForLogin(
    emailId,
    firstName,
    BuildContext context,
  ) async {
    final AccessController accessController = Get.find<AccessController>();
    try {
      isNameLoading(true);
      String? errorMessage = await UserService.addNameForLogin(
        emailId,
        firstName,
        accessController,
      );

      if (errorMessage == null) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("Name Added Successfully"),
              backgroundColor: Colors.green,
            ),
          );
        }
        Get.offAll(() => const HomeScreen());
      } else {
        Get.snackbar(
          'Error',
          errorMessage,
          backgroundColor: Appcolors.red,
          colorText: Appcolors.white,
        );
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'Name addition failed',
        backgroundColor: Appcolors.red,
        colorText: Appcolors.white,
      );
    } finally {
      isNameLoading(false);
    }
  }

  // 🔄 NEW: Clear login state
  void clearLoginState() {
    loginIdentifier.value = '';
    loginType.value = '';
  }
}
