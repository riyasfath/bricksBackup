// import 'package:bricksnmix/Controller/auth_controllers/AuthController.dart';
// import 'package:bricksnmix/generated/appColors.dart';
// import 'package:bricksnmix/generated/assets.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:get/get.dart';

// class OTPScreen extends StatefulWidget {
//   final String enteredEmailId;
//   const OTPScreen({super.key, required this.enteredEmailId});

//   @override
//   State<OTPScreen> createState() => _OTPScreenState();
// }

// class _OTPScreenState extends State<OTPScreen> {
//   final AuthController authController = Get.put(AuthController());
//   final _formKey = GlobalKey<FormState>();
//   final List<String> otpValues = List.generate(6, (_) => '');

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Appcolors.darkSpringGreen,
//       body: SingleChildScrollView(
//         child: Padding(
//           padding: const EdgeInsets.only(
//             left: 30,
//             top: 150,
//             right: 30,
//           ),
//           child: Column(
//             children: [
//               const SizedBox(height: 100),
//               Form(
//                 key: _formKey,
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     const Text(
//                       "Sign In with OTP",
//                       style: TextStyle(
//                         fontSize: 32,
//                         fontWeight: FontWeight.w600,
//                         color: Appcolors.pureWhite,
//                       ),
//                     ),
//                     const SizedBox(height: 50),
//                     const Text(
//                       "Enter One-Time OTP",
//                       style: TextStyle(
//                         fontSize: 16,
//                         fontWeight: FontWeight.w400,
//                         color: Appcolors.pureWhite,
//                       ),
//                     ),
//                     const SizedBox(height: 15),
//                     Row(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: List.generate(6, (index) {
//                         return SizedBox(
//                           width: 53,
//                           height: 40,
//                           child: Center(
//                             child: TextFormField(
//                               maxLength: 1,
//                               textAlign: TextAlign.center,
//                               keyboardType: TextInputType.number,
//                               style: const TextStyle(
//                                 fontSize: 16,
//                                 fontWeight: FontWeight.w500,
//                                 color: Appcolors.black,
//                               ),
//                               inputFormatters: [
//                                 FilteringTextInputFormatter.digitsOnly
//                               ],
//                               decoration: InputDecoration(
//                                 filled: true,
//                                 fillColor: Appcolors.pureWhite,
//                                 counterText: '',
//                                 errorStyle: const TextStyle(height: 0.1),
//                                 contentPadding:
//                                     const EdgeInsets.symmetric(vertical: 10),
//                                 border: OutlineInputBorder(
//                                   borderRadius: BorderRadius.circular(8),
//                                 ),
//                                 focusedBorder: OutlineInputBorder(
//                                   borderSide: const BorderSide(
//                                     color: Appcolors.pureWhite,
//                                   ),
//                                   borderRadius: BorderRadius.circular(8),
//                                 ),
//                               ),
//                               onChanged: (value) {
//                                 if (value.isNotEmpty) {
//                                   setState(() {
//                                     otpValues[index] = value;
//                                   });
//                                   FocusScope.of(context).nextFocus();
//                                 } else {
//                                   FocusScope.of(context).previousFocus();
//                                 }
//                               },
//                             ),
//                           ),
//                         );
//                       }),
//                     ),
//                     const SizedBox(height: 30),
//                     SizedBox(
//                       width: double.infinity,
//                       height: 40,
//                       child: Obx(
//                         () => ElevatedButton(
//                           onPressed: () async {
//                             if (_formKey.currentState!.validate()) {
//                               String otp = otpValues.join();
//                               authController.sendOtpForLogin(
//                                 widget.enteredEmailId,
//                                 otp,
//                                 context,
//                               );
//                             } else {
//                               ScaffoldMessenger.of(context).showSnackBar(
//                                 const SnackBar(content: Text("Invalid")),
//                               );
//                             }
//                             // Get.to(() => const NameScreen(enteredEmailId: ,));
//                           },
//                           style: ElevatedButton.styleFrom(
//                             backgroundColor: Appcolors.yellowOrange,
//                             foregroundColor: Appcolors.white,
//                             minimumSize: const Size(100, 30),
//                             shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(10),
//                             ),
//                           ),
//                           child: authController.isOtpLoading.isTrue
//                               ? const CircularProgressIndicator()
//                               : const Text(
//                                   'Confirm',
//                                   style: TextStyle(
//                                     fontSize: 15,
//                                     color: Appcolors.black,
//                                     fontWeight: FontWeight.w600,
//                                   ),
//                                 ),
//                         ),
//                       ),
//                     ),
//                     const SizedBox(height: 150),
//                     SizedBox(
//                       height: 50,
//                       child: Center(
//                         child: Image.asset(Assets.bricksNewLogo),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
import 'package:bricksnmix/Controller/auth_controllers/AuthController.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class OTPScreen extends StatefulWidget {
  final String identifier; // 🔄 CHANGED: was enteredEmailId
  final String type; // 🔄 NEW: 'mobile' or 'email'
  const OTPScreen({super.key, required this.identifier, required this.type});

  @override
  State<OTPScreen> createState() => _OTPScreenState();
}

class _OTPScreenState extends State<OTPScreen> {
  // ✅ FIXED: Use Get.find() NOT Get.put()
  final AuthController authController = Get.find<AuthController>();
  final _formKey = GlobalKey<FormState>();
  final List<String> otpValues = List.generate(6, (_) => '');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Appcolors.darkSpringGreen,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(
            left: 30,
            top: 150,
            right: 30,
          ),
          child: Column(
            children: [
              const SizedBox(height: 100),
              Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Sign In with OTP",
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.w600,
                        color: Appcolors.pureWhite,
                      ),
                    ),
                    const SizedBox(height: 50),

                    // 🔄 CHANGE 1: Dynamic title
                    Text(
                      "Enter One-Time OTP received on your ${widget.type == 'mobile' ? 'phone' : 'email'}",
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                        color: Appcolors.pureWhite,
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
                          size: 20,
                        ),
                        const SizedBox(width: 8),
                        Flexible(
                          child: Text(
                            widget.identifier,
                            style: const TextStyle(
                              color: Appcolors.white,
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 30),

                    // OTP Input Fields (UNCHANGED)
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: List.generate(6, (index) {
                        return SizedBox(
                          width: 53,
                          height: 40,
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
                              inputFormatters: [
                                FilteringTextInputFormatter.digitsOnly
                              ],
                              decoration: InputDecoration(
                                filled: true,
                                fillColor: Appcolors.pureWhite,
                                counterText: '',
                                errorStyle: const TextStyle(height: 0.1),
                                contentPadding:
                                    const EdgeInsets.symmetric(vertical: 10),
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
                                      authController.sendOtpForLogin(
                                          otp, context);
                                    } else {
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        const SnackBar(
                                            content: Text(
                                                "Enter complete 6-digit OTP")),
                                      );
                                    }
                                  } else {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                          content: Text("Invalid OTP")),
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
                              ? const CircularProgressIndicator(
                                  color: Appcolors.black)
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
                    const SizedBox(height: 20),

                    // 🔄 CHANGE 4: Dynamic resend
                    Center(
                      child: GestureDetector(
                        onTap: authController.isOtpLoading.isTrue
                            ? null
                            : () {
                                authController.postEmailLogin(
                                  widget.identifier,
                                  widget.type,
                                  context,
                                );
                              },
                        child: Text(
                          'Resend OTP via ${widget.type == "mobile" ? "SMS" : "email"}',
                          style: const TextStyle(
                            color: Appcolors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 130),
                    SizedBox(
                      height: 50,
                      child: Center(
                        child: Image.asset(Assets.bricksNewLogo),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
