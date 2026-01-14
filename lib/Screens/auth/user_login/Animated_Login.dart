// import 'package:bricksnmix/Controller/auth_controllers/AuthController.dart';
// import 'package:bricksnmix/Controller/auth_controllers/LoginController.dart';
// import 'package:bricksnmix/Screens/auth/user_auth/login.dart';
// import 'package:bricksnmix/Screens/auth/user_auth/sign_up/Create_Profile.dart';
// import 'package:bricksnmix/Screens/auth/user_login/password.dart';
// import 'package:bricksnmix/generated/appColors.dart';
// import 'package:bricksnmix/generated/assets.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';

// class AnimatedSemiLogin extends StatefulWidget {
//   const AnimatedSemiLogin({super.key});

//   @override
//   State<AnimatedSemiLogin> createState() => _AnimatedSemiLoginState();
// }

// class _AnimatedSemiLoginState extends State<AnimatedSemiLogin> {
//   LoginController loginController = Get.put(LoginController());
//   final AuthController authController = Get.put(AuthController());
//   final _formKey = GlobalKey<FormState>();

//   final TextEditingController emailController = TextEditingController();
//   final TextEditingController passwordController = TextEditingController();
//   final TextEditingController _emailController = TextEditingController();

//   bool passwordVisible = true;
//   bool isOtpLogin = true;
//   @override
//   void initState() {
//     _emailController.clear();
//     super.initState();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Appcolors.darkSpringGreen,
//       resizeToAvoidBottomInset: true,
//       body: Container(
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
//           child: Padding(
//             padding: const EdgeInsets.only(left: 15, top: 130, right: 15),
//             child: Center(
//               child: Form(
//                 key: _formKey,
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     const SizedBox(
//                       height: 60,
//                     ),
//                     const Text(
//                       "Sign In",
//                       style: TextStyle(
//                         fontSize: 24,
//                         fontWeight: FontWeight.w600,
//                         color: Appcolors.pureWhite,
//                       ),
//                     ),
//                     const SizedBox(height: 30),
//                     Container(
//                       height: 45,
//                       padding: const EdgeInsets.all(4),
//                       decoration: BoxDecoration(
//                         color: Appcolors.yellowOrange,
//                         borderRadius: BorderRadius.circular(8),
//                       ),
//                       child: Row(
//                         mainAxisAlignment: MainAxisAlignment.start,
//                         children: [
//                           SizedBox(
//                             width: 140,
//                             child: ElevatedButton(
//                               onPressed: () {
//                                 setState(() {
//                                   isOtpLogin = true;
//                                 });
//                               },
//                               style: ElevatedButton.styleFrom(
//                                 backgroundColor: isOtpLogin
//                                     ? Appcolors.pureWhite
//                                     : Appcolors.yellowOrange,
//                                 shape: RoundedRectangleBorder(
//                                   borderRadius: BorderRadius.circular(5),
//                                 ),
//                               ),
//                               child: Text(
//                                 'Login with OTP',
//                                 style: TextStyle(
//                                   color: isOtpLogin
//                                       ? Appcolors.black
//                                       : Appcolors.black,
//                                   fontSize: 12,
//                                   fontWeight: FontWeight.w900,
//                                 ),
//                               ),
//                             ),
//                           ),
//                           const SizedBox(width: 1),
//                           Expanded(
//                             child: ElevatedButton(
//                               onPressed: () {
//                                 setState(() {
//                                   isOtpLogin = false;
//                                 });
//                               },
//                               style: ElevatedButton.styleFrom(
//                                 backgroundColor: !isOtpLogin
//                                     ? Appcolors.pureWhite
//                                     : Appcolors.yellowOrange,
//                                 shape: RoundedRectangleBorder(
//                                   borderRadius: BorderRadius.circular(5),
//                                 ),
//                               ),
//                               child: Text(
//                                 'Login with Password',
//                                 style: TextStyle(
//                                   color: !isOtpLogin
//                                       ? Appcolors.black
//                                       : Appcolors.black,
//                                   fontSize: 12,
//                                   fontWeight: FontWeight.w900,
//                                 ),
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                     const SizedBox(height: 30),
//                     if (isOtpLogin) ...[
//                       buildOtpForm(),
//                     ] else ...[
//                       PasswordLoginForm(
//                         emailController: emailController,
//                         passwordController: passwordController,
//                         formKey: _formKey,
//                         loading: loginController.loading,
//                         onLogin: (email, password, context) {
//                           loginController.postLogin(email, password, context);
//                         },
//                       )
//                     ],
//                     const SizedBox(
//                       height: 80,
//                     ),
//                     SizedBox(
//                       height: 60,
//                       child: Center(
//                         child: Image.asset(Assets.newLogo),
//                       ),
//                     ),
//                     const SizedBox(
//                       height: 50,
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   /// **OTP Login Form**
//   Widget buildOtpForm() {
//     return Column(
//       children: [
//         SizedBox(
//           width: double.infinity,
//           height: 40,
//           child: TextFormField(
//             cursorColor: Appcolors.black,
//             controller: _emailController,
//             decoration: const InputDecoration(
//               hintText: "abcd@gmail.com",
//               errorStyle: TextStyle(height: 0.1),
//               hintStyle: TextStyle(fontSize: 13, color: Appcolors.textcolor),
//               filled: true,
//               fillColor: Appcolors.pureWhite,
//               contentPadding:
//                   EdgeInsets.symmetric(vertical: 16.0, horizontal: 10.0),
//               border: OutlineInputBorder(
//                 borderRadius: BorderRadius.all(Radius.circular(10)),
//                 borderSide: BorderSide.none,
//               ),
//             ),
//             validator: (value) {
//               if (value == null || value.isEmpty) {
//                 return 'Please enter your email';
//               }
//               if (!RegExp(r'^[^@]+@gmail\.com$').hasMatch(value)) {
//                 return 'Please enter a valid email';
//               }
//               return null;
//             },
//           ),
//         ),
//         const SizedBox(height: 30),
//         SizedBox(
//           width: double.infinity,
//           height: 40,
//           child: Obx(
//             () => ElevatedButton(
//               onPressed: authController.isEmailLoading.isTrue
//                   ? null
//                   : () async {
//                       if (_formKey.currentState!.validate()) {
//                         authController.postEmailLogin(
//                           _emailController.text,
//                           context,
//                         );
//                       } else {
//                         ScaffoldMessenger.of(context).showSnackBar(
//                           const SnackBar(content: Text("Invalid")),
//                         );
//                       }
//                     },
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: Appcolors.yellowOrange,
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//               ),
//               child: authController.isEmailLoading.isTrue
//                   ? const Row(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         SizedBox(
//                           width: 20,
//                           height: 20,
//                           child: CircularProgressIndicator(
//                             strokeWidth: 2,
//                             color: Appcolors.black,
//                           ),
//                         ),
//                         SizedBox(width: 10),
//                         Text(
//                           "Sending OTP...",
//                           style: TextStyle(
//                             fontSize: 15,
//                             color: Appcolors.black,
//                             fontWeight: FontWeight.w900,
//                           ),
//                         ),
//                       ],
//                     )
//                   : const Text(
//                       'Get OTP',
//                       style: TextStyle(
//                         fontSize: 15,
//                         color: Appcolors.black,
//                         fontWeight: FontWeight.w900,
//                       ),
//                     ),
//             ),
//           ),
//         ),
//         const SizedBox(height: 8),
//         Padding(
//           padding: const EdgeInsets.all(8.0),
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Row(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   InkWell(
//                     onTap: () {
//                       Get.to(() => const Login());
//                     },
//                     child: const Text(
//                       "SIGN IN ",
//                       style: TextStyle(
//                         fontSize: 14,
//                         color: Appcolors.yellowOrange,
//                         fontWeight: FontWeight.w600,
//                       ),
//                     ),
//                   ),
//                   const Text(
//                     "with password",
//                     style: TextStyle(
//                       fontSize: 14,
//                       color: Appcolors.pureWhite,
//                       fontWeight: FontWeight.w600,
//                     ),
//                   ),
//                 ],
//               ),
//               const Text(
//                 "Or",
//                 style: TextStyle(
//                   fontSize: 14,
//                   color: Appcolors.pureWhite,
//                   fontWeight: FontWeight.w400,
//                 ),
//               ),
//               InkWell(
//                 onTap: () {
//                   Get.to(() => const CreateProfile());
//                 },
//                 child: const Text(
//                   "Register Now",
//                   style: TextStyle(
//                     fontSize: 14,
//                     color: Appcolors.yellowOrange,
//                     fontWeight: FontWeight.w600,
//                   ),
//                 ),
//               ),
//               const SizedBox(height: 90),
//             ],
//           ),
//         ),
//       ],
//     );
//   }
// }
import 'package:bricksnmix/Controller/auth_controllers/AuthController.dart';
import 'package:bricksnmix/Controller/auth_controllers/LoginController.dart';
import 'package:bricksnmix/Screens/auth/user_auth/login.dart';
import 'package:bricksnmix/Screens/auth/user_auth/sign_up/Create_Profile.dart';
import 'package:bricksnmix/Screens/auth/user_login/password.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AnimatedSemiLogin extends StatefulWidget {
  const AnimatedSemiLogin({super.key});

  @override
  State<AnimatedSemiLogin> createState() => _AnimatedSemiLoginState();
}

class _AnimatedSemiLoginState extends State<AnimatedSemiLogin> {
  // ✅ FIXED: Use Get.find() NOT Get.put()
  LoginController loginController = Get.find<LoginController>();
  final AuthController authController = Get.find<AuthController>();
  final _formKey = GlobalKey<FormState>();

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController _identifierController =
      TextEditingController(); // 🔄 Renamed

  bool passwordVisible = true;
  bool isOtpLogin = true;

  @override
  void initState() {
    _identifierController.clear();
    super.initState();
  }

  @override
  void dispose() {
    _identifierController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Appcolors.darkSpringGreen,
      resizeToAvoidBottomInset: true,
      body: Container(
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
          child: Padding(
            padding: const EdgeInsets.only(left: 15, top: 130, right: 15),
            child: Center(
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 60),
                    const Text(
                      "Sign In",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w600,
                        color: Appcolors.pureWhite,
                      ),
                    ),
                    const SizedBox(height: 30),

                    // Toggle buttons (UNCHANGED)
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
                              onPressed: () {
                                setState(() {
                                  isOtpLogin = true;
                                });
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: isOtpLogin
                                    ? Appcolors.pureWhite
                                    : Appcolors.yellowOrange,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(5),
                                ),
                              ),
                              child: Text(
                                'Login with OTP',
                                style: TextStyle(
                                  color: isOtpLogin
                                      ? Appcolors.black
                                      : Appcolors.black,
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
                                backgroundColor: !isOtpLogin
                                    ? Appcolors.pureWhite
                                    : Appcolors.yellowOrange,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(5),
                                ),
                              ),
                              child: Text(
                                'Login with Password',
                                style: TextStyle(
                                  color: !isOtpLogin
                                      ? Appcolors.black
                                      : Appcolors.black,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w900,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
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
                    const SizedBox(height: 80),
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
          ),
        ),
      ),
    );
  }

  /// **🔄 UPDATED OTP Login Form**
  Widget buildOtpForm() {
    return Column(
      children: [
        // 🔄 CHANGE 1: Unified input field
        SizedBox(
          width: double.infinity,
          height: 40,
          child: TextFormField(
            cursorColor: Appcolors.black,
            controller: _identifierController, // 🔄 Renamed
            keyboardType: TextInputType.text, // 🔄 Phone+Email support
            decoration: const InputDecoration(
              hintText: "Phone (+919496697204) or Email", // 🔄 UNIFIED
              errorStyle: TextStyle(height: 0.1),
              hintStyle: TextStyle(fontSize: 13, color: Appcolors.textcolor),
              filled: true,
              fillColor: Appcolors.pureWhite,
              contentPadding:
                  EdgeInsets.symmetric(vertical: 16.0, horizontal: 10.0),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(10)),
                borderSide: BorderSide.none,
              ),
            ),
            validator: (value) {
              // 🔄 CHANGE 2: Unified validation
              if (value == null || value.trim().isEmpty) {
                return 'Please enter phone or email';
              }
              final cleanedValue = value.trim().replaceAll(' ', '');

              // Email validation
              final emailRegex =
                  RegExp(r'^[a-zA-Z0-9._%-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');
              // Phone validation (E.164 format)
              final phoneRegex = RegExp(r'^\+?[1-9]\d{1,14}$');

              if (!emailRegex.hasMatch(cleanedValue) &&
                  !phoneRegex.hasMatch(cleanedValue)) {
                return 'Enter valid phone (+919496697204) or email';
              }
              return null;
            },
          ),
        ),
        const SizedBox(height: 30),

        // 🔄 CHANGE 3: Updated Get OTP button
        SizedBox(
          width: double.infinity,
          height: 40,
          child: Obx(
            () => ElevatedButton(
              onPressed: authController.isEmailLoading.isTrue
                  ? null
                  : () async {
                      if (_formKey.currentState!.validate()) {
                        final input = _identifierController.text.trim();
                        // 🔄 AUTO-DETECT TYPE
                        final emailRegex = RegExp(
                            r'^[a-zA-Z0-9._%-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');
                        final inputType =
                            emailRegex.hasMatch(input) ? 'email' : 'mobile';

                        // ✅ FIXED: Correct unified API call
                        authController.postEmailLogin(
                          input,
                          inputType,
                          context,
                        );
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text("Invalid input")),
                        );
                      }
                    },
              style: ElevatedButton.styleFrom(
                backgroundColor: Appcolors.yellowOrange,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: authController.isEmailLoading.isTrue
                  ? const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Appcolors.black,
                          ),
                        ),
                        SizedBox(width: 10),
                        Text(
                          "Sending OTP...",
                          style: TextStyle(
                            fontSize: 15,
                            color: Appcolors.black,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ],
                    )
                  : const Text(
                      'Get OTP',
                      style: TextStyle(
                        fontSize: 15,
                        color: Appcolors.black,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
            ),
          ),
        ),
        const SizedBox(height: 8),

        // Footer links (UNCHANGED)
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  InkWell(
                    onTap: () {
                      Get.to(() => const Login());
                    },
                    child: const Text(
                      "SIGN IN ",
                      style: TextStyle(
                        fontSize: 14,
                        color: Appcolors.yellowOrange,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const Text(
                    "with password",
                    style: TextStyle(
                      fontSize: 14,
                      color: Appcolors.pureWhite,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              const Text(
                "Or",
                style: TextStyle(
                  fontSize: 14,
                  color: Appcolors.pureWhite,
                  fontWeight: FontWeight.w400,
                ),
              ),
              InkWell(
                onTap: () {
                  Get.to(() => const CreateProfile());
                },
                child: const Text(
                  "Register Now",
                  style: TextStyle(
                    fontSize: 14,
                    color: Appcolors.yellowOrange,
                    fontWeight: FontWeight.w600,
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
