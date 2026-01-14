// import 'package:bricksnmix/Controller/profile_controller/ProfileController.dart';
// import 'package:bricksnmix/Controller/auth_controllers/AuthController.dart';
// import 'package:bricksnmix/Screens/auth/user_auth/login.dart';
// import 'package:bricksnmix/generated/appColors.dart';
// import 'package:bricksnmix/generated/assets.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:get/get.dart';

// class SemiOTP extends StatefulWidget {
//   final String enteredEmailId;
//   const SemiOTP({super.key, required this.enteredEmailId});

//   @override
//   State<SemiOTP> createState() => _SemiOTPState();
// }

// class _SemiOTPState extends State<SemiOTP> {
//   final AuthController authController = Get.put(AuthController());
//   final _formKey = GlobalKey<FormState>();
//   final List<String> otpValues = List.generate(6, (_) => '');
//   final ProfileController profileController = Get.put(ProfileController());
//   List<FocusNode> otpFocusNodes = List.generate(6, (_) => FocusNode());

//   @override
//   void dispose() {
//     for (var node in otpFocusNodes) {
//       node.dispose();
//     }
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Appcolors.darkSpringGreen,
//       body: Container(
//         height: double.infinity,
//         margin: const EdgeInsets.only(
//           top: 40,
//           left: 15,
//           right: 15,
//           bottom: 30,
//         ),
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(20),
//           border: Border.all(
//             color: Appcolors.pureWhite,
//             width: 2.0,
//           ),
//         ),
//         child: SingleChildScrollView(
//           child: Column(
//             children: [
//               Align(
//                 alignment: Alignment.bottomLeft,
//                 child: Padding(
//                   padding: const EdgeInsets.only(left: 8.0),
//                   child: IconButton(
//                     icon: const Icon(
//                       Icons.arrow_back,
//                       color: Appcolors.pureWhite,
//                     ),
//                     onPressed: () {
//                       Get.back();
//                     },
//                   ),
//                 ),
//               ),
//               const SizedBox(height: 180),
//               Padding(
//                 padding: const EdgeInsets.only(
//                   left: 15,
//                   right: 15,
//                 ),
//                 child: Form(
//                   key: _formKey,
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Container(
//                         height: 40,
//                         padding: const EdgeInsets.all(4),
//                         decoration: BoxDecoration(
//                           color: Appcolors.yellowOrange,
//                           borderRadius: BorderRadius.circular(8),
//                         ),
//                         child: Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             SizedBox(
//                               width: 150,
//                               child: ElevatedButton(
//                                 onPressed: () {
//                                   // Get.to(() => LoginWithOTPPage());
//                                 },
//                                 style: ElevatedButton.styleFrom(
//                                   backgroundColor: Appcolors.pureWhite,
//                                   shape: RoundedRectangleBorder(
//                                     borderRadius: BorderRadius.circular(8),
//                                   ),
//                                 ),
//                                 child: const Text(
//                                   'Login with OTP',
//                                   style: TextStyle(
//                                     color: Appcolors.black,
//                                     fontSize: 12,
//                                     fontWeight: FontWeight.w900,
//                                   ),
//                                 ),
//                               ),
//                             ),
//                             ElevatedButton(
//                               onPressed: () {
//                                 Get.to(() => const Login());
//                               },
//                               style: ElevatedButton.styleFrom(
//                                 backgroundColor: Colors.transparent,
//                                 shadowColor: Colors.transparent,
//                               ),
//                               child: const Text(
//                                 'Login with Password',
//                                 overflow: TextOverflow.ellipsis,
//                                 softWrap: false,
//                                 style: TextStyle(
//                                   color: Appcolors.black,
//                                   fontSize: 12,
//                                   fontWeight: FontWeight.w900,
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                       const SizedBox(height: 15),
//                       const Center(
//                         child: Text(
//                           "Enter OTP received on your Email ID",
//                           style: TextStyle(
//                             fontSize: 14,
//                             fontWeight: FontWeight.w400,
//                             color: Appcolors.pureWhite,
//                           ),
//                         ),
//                       ),
//                       const SizedBox(height: 15),
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           const Icon(
//                             Icons.email,
//                             color: Appcolors.yellowOrange,
//                             size: 24,
//                           ),
//                           const SizedBox(width: 8),
//                           Text(
//                             widget.enteredEmailId,
//                             style: const TextStyle(
//                               color: Appcolors.white,
//                               fontSize: 12,
//                               fontWeight: FontWeight.bold,
//                             ),
//                           )
//                         ],
//                       ),
//                       const SizedBox(height: 15),
//                       Row(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: List.generate(6, (index) {
//                           return SizedBox(
//                             width: 50,
//                             height: 45,
//                             child: Center(
//                               child: TextFormField(
//                                 focusNode: otpFocusNodes[index],
//                                 maxLength: 1,
//                                 textAlign: TextAlign.center,
//                                 keyboardType: TextInputType.number,
//                                 textInputAction: index < 5
//                                     ? TextInputAction.next
//                                     : TextInputAction.done,
//                                 autocorrect: false,
//                                 enableSuggestions: false,
//                                 style: const TextStyle(
//                                   fontSize: 16,
//                                   fontWeight: FontWeight.w500,
//                                   color: Appcolors.black,
//                                 ),
//                                 inputFormatters: [
//                                   FilteringTextInputFormatter.digitsOnly,
//                                 ],
//                                 decoration: InputDecoration(
//                                   filled: true,
//                                   fillColor: Appcolors.pureWhite,
//                                   counterText: '',
//                                   errorStyle: const TextStyle(height: 0.1),
//                                   contentPadding:
//                                       const EdgeInsets.symmetric(vertical: 10),
//                                   border: OutlineInputBorder(
//                                     borderRadius: BorderRadius.circular(8),
//                                   ),
//                                   focusedBorder: OutlineInputBorder(
//                                     borderSide: const BorderSide(
//                                       color: Appcolors.pureWhite,
//                                     ),
//                                     borderRadius: BorderRadius.circular(8),
//                                   ),
//                                 ),
//                                 onChanged: (value) {
//                                   if (value.isNotEmpty) {
//                                     setState(() {
//                                       otpValues[index] = value;
//                                     });
//                                     if (index < 5) {
//                                       otpFocusNodes[index + 1]
//                                           .requestFocus(); // Move to next field
//                                     } else {
//                                       otpFocusNodes[index]
//                                           .unfocus(); // Hide keyboard after last input
//                                     }
//                                   } else {
//                                     if (index > 0) {
//                                       otpFocusNodes[index - 1]
//                                           .requestFocus(); // Move to previous field on delete
//                                     }
//                                   }
//                                 },
//                               ),
//                             ),
//                           );
//                         }),
//                       ),
//                       const SizedBox(height: 15),
//                       const Center(
//                         child: Text(
//                           'Didn’t get the OTP?',
//                           style: TextStyle(
//                             color: Appcolors.white,
//                             fontSize: 12,
//                             fontWeight: FontWeight.normal,
//                           ),
//                         ),
//                       ),
//                       const SizedBox(height: 25),
//                       Center(
//                         child: InkWell(
//                           onTap: () {
//                             authController.postEmailLogin(
//                               widget.enteredEmailId,
//                               context,
//                             );
//                           },
//                           child: const Text(
//                             'Resend OTP via email',
//                             style: TextStyle(
//                               color: Appcolors.white,
//                               fontSize: 13,
//                               fontWeight: FontWeight.bold,
//                             ),
//                           ),
//                         ),
//                       ),
//                       const SizedBox(height: 30),
//                       SizedBox(
//                         width: double.infinity,
//                         height: 40,
//                         child: Obx(
//                           () => ElevatedButton(
//                             onPressed: () async {
//                               if (_formKey.currentState!.validate()) {
//                                 String otp = otpValues.join();
//                                 authController.sendOtpForLogin(
//                                   widget.enteredEmailId,
//                                   otp,
//                                   context,
//                                 );
//                               } else {
//                                 ScaffoldMessenger.of(context).showSnackBar(
//                                   const SnackBar(content: Text("Invalid")),
//                                 );
//                               }
//                             },
//                             style: ElevatedButton.styleFrom(
//                               backgroundColor: Appcolors.yellowOrange,
//                               foregroundColor: Appcolors.white,
//                               minimumSize: const Size(100, 30),
//                               shape: RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.circular(10),
//                               ),
//                             ),
//                             child: authController.isOtpLoading.isTrue
//                                 ? const CircularProgressIndicator()
//                                 : const Text(
//                                     'Confirm',
//                                     style: TextStyle(
//                                       fontSize: 15,
//                                       color: Appcolors.black,
//                                       fontWeight: FontWeight.w600,
//                                     ),
//                                   ),
//                           ),
//                         ),
//                       ),
//                       const SizedBox(height: 100),
//                       SizedBox(
//                         height: 60,
//                         child: Center(
//                           child: Image.asset(Assets.newLogo),
//                         ),
//                       ),
//                       const SizedBox(
//                         height: 50,
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
import 'package:bricksnmix/Controller/auth_controllers/LoginController.dart';
import 'package:bricksnmix/Controller/profile_controller/ProfileController.dart';
import 'package:bricksnmix/Controller/auth_controllers/AuthController.dart';
import 'package:bricksnmix/Screens/auth/user_login/password.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class AnimatedSemiOTP extends StatefulWidget {
  final String identifier; // 🔄 CHANGED: was enteredEmailId
  final String type; // 🔄 NEW: 'mobile' or 'email'
  const AnimatedSemiOTP(
      {super.key, required this.identifier, required this.type});

  @override
  State<AnimatedSemiOTP> createState() => _AnimatedSemiOTPState();
}

class _AnimatedSemiOTPState extends State<AnimatedSemiOTP> {
  // ✅ FIXED: Use Get.find() NOT Get.put()
  LoginController loginController = Get.find<LoginController>();
  final AuthController authController = Get.find<AuthController>();
  final _formKey = GlobalKey<FormState>();
  final List<String> otpValues = List.generate(6, (_) => '');
  final ProfileController profileController = Get.find<ProfileController>();

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool isOtpLogin = true;

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Appcolors.darkSpringGreen,
      body: Container(
        height: double.infinity,
        margin: const EdgeInsets.only(
          top: 40,
          left: 15,
          right: 15,
          bottom: 30,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: Appcolors.pureWhite,
            width: 2.0,
          ),
        ),
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Back button (UNCHANGED)
              Align(
                alignment: Alignment.bottomLeft,
                child: Padding(
                  padding: const EdgeInsets.only(left: 8.0),
                  child: IconButton(
                    icon: const Icon(
                      Icons.arrow_back,
                      color: Appcolors.pureWhite,
                    ),
                    onPressed: () {
                      Get.back();
                    },
                  ),
                ),
              ),
              const SizedBox(height: 180),
              Padding(
                padding: const EdgeInsets.only(
                  left: 15,
                  right: 15,
                ),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Toggle buttons (UNCHANGED - but OTP always selected)
                      Container(
                        height: 45,
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: Appcolors.yellowOrange,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            SizedBox(
                              width: 140,
                              child: ElevatedButton(
                                onPressed: null, // ✅ OTP always selected
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Appcolors.pureWhite,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(5),
                                  ),
                                ),
                                child: const Text(
                                  'Login with OTP',
                                  style: TextStyle(
                                    color: Appcolors.black,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w900,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 1),
                            Expanded(
                              child: ElevatedButton(
                                onPressed: () {
                                  setState(() {
                                    isOtpLogin = false;
                                  });
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Appcolors.yellowOrange,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(5),
                                  ),
                                ),
                                child: const Text(
                                  'Login with Password',
                                  style: TextStyle(
                                    color: Appcolors.black,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w900,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 15),
                      const SizedBox(height: 30),

                      // 🔄 OTP/PASSWORD TOGGLE
                      if (isOtpLogin) ...[
                        buildOtpForm(),
                      ] else ...[
                        PasswordLoginForm(
                          emailController: emailController,
                          passwordController: passwordController,
                          formKey: _formKey,
                          loading: loginController.loading,
                          onLogin: (email, password, context) {
                            loginController.postLogin(email, password, context);
                          },
                        )
                      ],
                      const SizedBox(height: 100),
                      SizedBox(
                        height: 60,
                        child: Center(
                          child: Image.asset(Assets.newLogo),
                        ),
                      ),
                      const SizedBox(height: 50),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// **🔄 UPDATED OTP Form**
  Widget buildOtpForm() {
    return Column(
      children: [
        // 🔄 CHANGE 1: Dynamic messaging
        Center(
          child: Text(
            "Enter OTP received on your ${widget.type == 'mobile' ? 'phone' : 'email'}",
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: Appcolors.pureWhite,
            ),
          ),
        ),
        const SizedBox(height: 15),

        // 🔄 CHANGE 2: Dynamic identifier display
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              widget.type == 'mobile' ? Icons.phone : Icons.email,
              color: Appcolors.yellowOrange,
              size: 24,
            ),
            const SizedBox(width: 8),
            Flexible(
              child: Text(
                widget.identifier,
                style: const TextStyle(
                  color: Appcolors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            )
          ],
        ),
        const SizedBox(height: 15),

        // OTP Input Fields (UNCHANGED)
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(6, (index) {
            return SizedBox(
              width: 50,
              height: 45,
              child: Center(
                child: TextFormField(
                  maxLength: 1,
                  textAlign: TextAlign.center,
                  keyboardType: TextInputType.number,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Appcolors.black,
                  ),
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Appcolors.pureWhite,
                    counterText: '',
                    errorStyle: const TextStyle(height: 0.1),
                    contentPadding: const EdgeInsets.symmetric(vertical: 10),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: const BorderSide(
                        color: Appcolors.pureWhite,
                      ),
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  onChanged: (value) {
                    if (value.isNotEmpty) {
                      setState(() {
                        otpValues[index] = value;
                      });
                      FocusScope.of(context).nextFocus();
                    } else {
                      FocusScope.of(context).previousFocus();
                    }
                  },
                ),
              ),
            );
          }),
        ),
        const SizedBox(height: 30),

        // 🔄 CHANGE 3: Simplified verify call
        SizedBox(
          width: double.infinity,
          height: 40,
          child: Obx(
            () => ElevatedButton(
              onPressed: authController.isOtpLoading.isTrue
                  ? null
                  : () async {
                      if (_formKey.currentState!.validate()) {
                        String otp = otpValues.join();
                        if (otp.length == 6) {
                          // ✅ FIXED: Simplified - uses controller state
                          authController.sendOtpForLogin(otp, context);
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                                content: Text("Enter complete 6-digit OTP")),
                          );
                        }
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text("Invalid OTP")),
                        );
                      }
                    },
              style: ElevatedButton.styleFrom(
                backgroundColor: Appcolors.yellowOrange,
                foregroundColor: Appcolors.white,
                minimumSize: const Size(100, 30),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: authController.isOtpLoading.isTrue
                  ? const CircularProgressIndicator(color: Appcolors.black)
                  : const Text(
                      'Confirm',
                      style: TextStyle(
                        fontSize: 15,
                        color: Appcolors.black,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
            ),
          ),
        ),
      ],
    );
  }
}
