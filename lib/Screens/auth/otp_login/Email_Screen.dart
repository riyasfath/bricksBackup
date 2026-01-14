// import 'package:bricksnmix/Controller/auth_controllers/AuthController.dart';
// import 'package:bricksnmix/Screens/auth/user_auth/sign_up/Create_Profile.dart';
// import 'package:bricksnmix/Screens/auth/user_auth/login.dart';
// import 'package:bricksnmix/generated/appColors.dart';
// import 'package:bricksnmix/generated/assets.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';

// class EmailScreen extends StatefulWidget {
//   const EmailScreen({super.key});

//   @override
//   State<EmailScreen> createState() => _EmailScreenState();
// }

// class _EmailScreenState extends State<EmailScreen> {
//   final AuthController authController = Get.put(AuthController());
//   final _formKey = GlobalKey<FormState>();
//   final TextEditingController _emailController = TextEditingController();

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
//       body: SingleChildScrollView(
//         child: Padding(
//           padding: const EdgeInsets.only(
//             left: 30,
//             top: 150,
//             right: 30,
//           ),
//           child: Center(
//             child: Form(
//               key: _formKey,
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   const SizedBox(
//                     height: 100,
//                   ),
//                   const Text(
//                     "Sign In with OTP",
//                     style: TextStyle(
//                       fontSize: 32,
//                       fontWeight: FontWeight.w600,
//                       color: Appcolors.pureWhite,
//                     ),
//                   ),
//                   const SizedBox(height: 50),
//                   const Row(
//                     children: [
//                       Text(
//                         "Email ID",
//                         style: TextStyle(
//                           fontSize: 16,
//                           fontWeight: FontWeight.w400,
//                           color: Appcolors.pureWhite,
//                         ),
//                       ),
//                       Text("*", style: TextStyle(color: Appcolors.red)),
//                     ],
//                   ),
//                   const SizedBox(
//                     height: 8,
//                   ),
//                   SizedBox(
//                     width: double.infinity,
//                     height: 40,
//                     child: TextFormField(
//                       cursorColor: Appcolors.black,
//                       controller: _emailController,
//                       decoration: const InputDecoration(
//                         hintText: "abcd@gmail.com",
//                         errorStyle: TextStyle(
//                           height: 0.1,
//                         ),
//                         hintStyle: TextStyle(
//                           fontSize: 13,
//                           color: Appcolors.textcolor,
//                         ),
//                         filled: true,
//                         fillColor: Appcolors.pureWhite,
//                         contentPadding: EdgeInsets.symmetric(
//                           vertical: 16.0,
//                           horizontal: 10.0,
//                         ),
//                         border: OutlineInputBorder(
//                           borderRadius: BorderRadius.all(
//                             Radius.circular(10),
//                           ),
//                           borderSide: BorderSide.none,
//                         ),
//                       ),
//                       validator: (value) {
//                         if (value == null || value.isEmpty) {
//                           return 'Please enter your email';
//                         }
//                         if (!RegExp(r'^[^@]+@gmail\.com$').hasMatch(value)) {
//                           return 'Please enter a valid email';
//                         }
//                         return null;
//                       },
//                     ),
//                   ),
//                   const SizedBox(height: 30),
//                   SizedBox(
//                     width: double.infinity,
//                     height: 40,
//                     child: Obx(
//                       () => ElevatedButton(
//                         onPressed: authController.isEmailLoading.isTrue
//                             ? null
//                             : () async {
//                                 if (_formKey.currentState!.validate()) {
//                                   authController.postEmailLogin(
//                                     _emailController.text,
//                                     context,
//                                   );
//                                 } else {
//                                   ScaffoldMessenger.of(context).showSnackBar(
//                                     const SnackBar(content: Text("Invalid")),
//                                   );
//                                 }
//                               },
//                         style: ElevatedButton.styleFrom(
//                           backgroundColor: Appcolors.yellowOrange,
//                           foregroundColor: Appcolors.pureWhite,
//                           minimumSize: const Size(100, 30),
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(10),
//                           ),
//                         ),
//                         child: authController.isEmailLoading.isTrue
//                             ? const CircularProgressIndicator()
//                             : const Text(
//                                 'Get OTP',
//                                 style: TextStyle(
//                                   fontSize: 15,
//                                   color: Appcolors.black,
//                                   fontWeight: FontWeight.w600,
//                                 ),
//                               ),
//                       ),
//                     ),
//                   ),
//                   const SizedBox(height: 20),
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Row(
//                         mainAxisSize: MainAxisSize.min,
//                         children: [
//                           InkWell(
//                             onTap: () {
//                               Get.to(() => const Login());
//                             },
//                             child: const Text(
//                               "SIGN IN ",
//                               style: TextStyle(
//                                 fontSize: 16,
//                                 color: Appcolors.yellowOrange,
//                                 fontWeight: FontWeight.w600,
//                               ),
//                             ),
//                           ),
//                           const Text(
//                             "with password",
//                             style: TextStyle(
//                               fontSize: 16,
//                               color: Appcolors.pureWhite,
//                               fontWeight: FontWeight.w600,
//                             ),
//                           ),
//                         ],
//                       ),
//                       const Text(
//                         "Or",
//                         style: TextStyle(
//                           fontSize: 14,
//                           color: Appcolors.pureWhite,
//                           fontWeight: FontWeight.w400,
//                         ),
//                       ),
//                       InkWell(
//                         onTap: () {
//                           Get.to(() => const CreateProfile());
//                         },
//                         child: const Text(
//                           "Register Now",
//                           style: TextStyle(
//                             fontSize: 16,
//                             color: Appcolors.yellowOrange,
//                             fontWeight: FontWeight.w600,
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                   const SizedBox(height: 150),
//                   SizedBox(
//                     height: 50,
//                     child: Center(
//                       child: Image.asset(Assets.bricksNewLogo),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
import 'package:bricksnmix/Controller/auth_controllers/AuthController.dart';
import 'package:bricksnmix/Screens/auth/user_auth/sign_up/Create_Profile.dart';
import 'package:bricksnmix/Screens/auth/user_auth/login.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class EmailScreen extends StatefulWidget {
  const EmailScreen({super.key});

  @override
  State<EmailScreen> createState() => _EmailScreenState();
}

class _EmailScreenState extends State<EmailScreen> {
  // ✅ FIXED: Use Get.find() NOT Get.put()
  final AuthController authController = Get.find<AuthController>();
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _identifierController =
      TextEditingController(); // 🔄 Renamed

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
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(
            left: 30,
            top: 150,
            right: 30,
          ),
          child: Center(
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 100),
                  const Text(
                    "Sign In with OTP",
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.w600,
                      color: Appcolors.pureWhite,
                    ),
                  ),
                  const SizedBox(height: 50),

                  // 🔄 CHANGE 1: "Phone or Email" label
                  Row(
                    children: [
                      Text(
                        "Phone or Email", // 🔄 UNIFIED
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w400,
                          color: Appcolors.pureWhite,
                        ),
                      ),
                      Text("*", style: TextStyle(color: Appcolors.red)),
                    ],
                  ),
                  const SizedBox(height: 8),

                  // 🔄 CHANGE 2: Unified input field
                  SizedBox(
                    width: double.infinity,
                    height: 40,
                    child: TextFormField(
                      cursorColor: Appcolors.black,
                      controller: _identifierController, // 🔄 Renamed
                      keyboardType:
                          TextInputType.text, // 🔄 Supports phone+email
                      decoration: const InputDecoration(
                        hintText:
                            "Phone (+919496697204) or Email", // 🔄 UNIFIED
                        errorStyle: TextStyle(height: 0.1),
                        hintStyle: TextStyle(
                          fontSize: 13,
                          color: Appcolors.textcolor,
                        ),
                        filled: true,
                        fillColor: Appcolors.pureWhite,
                        contentPadding: EdgeInsets.symmetric(
                          vertical: 16.0,
                          horizontal: 10.0,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.all(Radius.circular(10)),
                          borderSide: BorderSide.none,
                        ),
                      ),
                      validator: (value) {
                        // 🔄 CHANGE 3: Unified validation
                        if (value == null || value.trim().isEmpty) {
                          return 'Please enter phone or email';
                        }
                        final cleanedValue = value.trim().replaceAll(' ', '');

                        // Email validation
                        final emailRegex = RegExp(
                            r'^[a-zA-Z0-9._%-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');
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

                  // 🔄 CHANGE 4: Updated button call
                  SizedBox(
                    width: double.infinity,
                    height: 40,
                    child: Obx(
                      () => ElevatedButton(
                        onPressed: authController.isEmailLoading.isTrue
                            ? null
                            : () async {
                                if (_formKey.currentState!.validate()) {
                                  final input =
                                      _identifierController.text.trim();
                                  // 🔄 AUTO-DETECT TYPE
                                  final emailRegex = RegExp(
                                      r'^[a-zA-Z0-9._%-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');
                                  final inputType = emailRegex.hasMatch(input)
                                      ? 'email'
                                      : 'mobile';

                                  // ✅ FIXED: Correct parameters (identifier, type, context)
                                  authController.postEmailLogin(
                                    input,
                                    inputType,
                                    context,
                                  );
                                } else {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                        content: Text("Invalid input")),
                                  );
                                }
                              },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Appcolors.yellowOrange,
                          foregroundColor: Appcolors.pureWhite,
                          minimumSize: const Size(100, 30),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: authController.isEmailLoading.isTrue
                            ? const CircularProgressIndicator(
                                color: Appcolors.black)
                            : const Text(
                                'Get OTP',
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
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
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
                                fontSize: 16,
                                color: Appcolors.yellowOrange,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          const Text(
                            "with password",
                            style: TextStyle(
                              fontSize: 16,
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
                            fontSize: 16,
                            color: Appcolors.yellowOrange,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 150),
                  SizedBox(
                    height: 50,
                    child: Center(
                      child: Image.asset(Assets.bricksNewLogo),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
