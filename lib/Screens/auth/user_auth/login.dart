import 'package:bricksnmix/Controller/auth_controllers/LoginController.dart';
import 'package:bricksnmix/Screens/auth/forgot_password/email.dart';
import 'package:bricksnmix/Screens/auth/user_auth/sign_up/Create_Profile.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  bool passwordVisible = true;
  late final TextEditingController emailController;
  late final TextEditingController passwordController;
  final GlobalKey<FormState> anFormKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    emailController = TextEditingController();
    passwordController = TextEditingController();
    passwordVisible = true;
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    LoginController loginController = Get.put(LoginController());
    final anFormKey = GlobalKey<FormState>();

    return Scaffold(
      backgroundColor: Appcolors.darkSpringGreen,
      body: SingleChildScrollView(
        child: Container(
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
          child: Stack(
            children: [
              Align(
                alignment: FractionalOffset.topLeft,
                child: Column(
                  children: [
                    const SizedBox(
                      height: 10,
                    ),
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
                    Padding(
                      padding: const EdgeInsets.only(
                        left: 20,
                        top: 40,
                        right: 20,
                        bottom: 0,
                      ),
                      child: SingleChildScrollView(
                        child: Form(
                          key: anFormKey,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SizedBox(height: 50),
                              const Text(
                                "Sign In",
                                style: TextStyle(
                                  fontSize: 25,
                                  color: Appcolors.pureWhite,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 70),
        
                              SizedBox(
                                width: double.infinity,
                                height: 40,
                                child: TextFormField(
                                  obscureText: false,
                                  controller: emailController,
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return 'required';
                                    }
                                    return null;
                                  },
                                  decoration: const InputDecoration(
                                    contentPadding: EdgeInsets.symmetric(
                                      vertical: 16.0,
                                      horizontal: 10.0,
                                    ),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.all(
                                        Radius.circular(10),
                                      ),
                                      borderSide: BorderSide.none,
                                    ),
                                    filled: true,
                                    fillColor: Appcolors.white,
                                    hintText: "Email ID",
                                    errorStyle: TextStyle(height: 0.1),
                                    hintStyle: TextStyle(
                                      fontSize: 13,
                                      color: Appcolors.textcolor,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 40),
                              SizedBox(
                                width: double.infinity,
                                height: 40,
                                child: TextFormField(
                                  obscureText: passwordVisible,
                                  controller: passwordController,
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return 'required';
                                    }
                                    return null;
                                  },
                                  decoration: InputDecoration(
                                    contentPadding: const EdgeInsets.symmetric(
                                      vertical: 16.0,
                                      horizontal: 10.0,
                                    ),
                                    filled: true,
                                    fillColor: Appcolors.white,
                                    border: const OutlineInputBorder(
                                      borderRadius: BorderRadius.all(
                                        Radius.circular(10),
                                      ),
                                      borderSide: BorderSide.none,
                                    ),
                                    hintText: "Password",
                                    errorStyle: const TextStyle(height: 0.1),
                                    hintStyle: const TextStyle(
                                      fontSize: 13,
                                      color: Appcolors.textcolor,
                                    ),
                                    suffixIcon: IconButton(
                                      icon: Icon(
                                        passwordVisible
                                            ? Icons.visibility_off
                                            : Icons.visibility,
                                      ),
                                      onPressed: () {
                                        setState(() {
                                          passwordVisible = !passwordVisible;
                                        });
                                      },
                                    ),
                                  ),
                                  keyboardType: TextInputType.visiblePassword,
                                  textInputAction: TextInputAction.done,
                                ),
                              ),
                              const SizedBox(height: 10),
                              Align(
                                alignment: Alignment.topRight,
                                child: InkWell(
                                  onTap: () {
                                    Get.to(() => const EmailScreenSection());
                                  },
                                  child: const Text(
                                    "Forgot Password?",
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: Appcolors.yellowOrange,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 30),
                              Stack(
                                children: [
                                  Align(
                                    alignment: FractionalOffset.center,
                                    child: SizedBox(
                                      width: double.infinity,
                                      height: 40,
                                      child: Obx(
                                        () => ElevatedButton(
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor:
                                                Appcolors.yellowOrange,
                                            foregroundColor: Appcolors.white,
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                            ),
                                          ),
                                          onPressed:
                                              loginController.loading.isTrue
                                                  ? null
                                                  : () async {
                                                      if (anFormKey.currentState!
                                                          .validate()) {
                                                        loginController.postLogin(
                                                          emailController.text,
                                                          passwordController.text,
                                                          context,
                                                        );
                                                      }
                                                    },
                                          child: loginController.loading.isTrue
                                              ? const CircularProgressIndicator()
                                              : const Text(
                                                  'SIGN IN',
                                                  style: TextStyle(
                                                    fontSize: 15,
                                                    color: Appcolors.black,
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              // const SizedBox(
                              //   height: 35,
                              // ),
                              // const Align(
                              //   alignment: FractionalOffset.center,
                              //   child: Text(
                              //     "or sign in with",
                              //     style: TextStyle(
                              //       fontSize: 12,
                              //       color: Appcolors.textcolor,
                              //     ),
                              //   ),
                              // ),
                              // const SizedBox(height: 35),
                              // Row(
                              //   mainAxisAlignment: MainAxisAlignment.spaceAround,
                              //   children: [
                              //     // const SizedBox(width: 20),
                              //     InkWell(
                              //       onTap: () {
                              //         print("button tapped");
                              //       },
                              //       child: Googlecustomwidgett(
                              //         Image: Image.asset(
                              //           Assets.googlelogo,
                              //           width: 37,
                              //         ),
                              //       ),
                              //     ),
                              //     InkWell(
                              //       onTap: () {},
                              //       child: Googlecustomwidgett(
                              //         Image: Image.asset(
                              //           Assets.facebooklogo,
                              //           width: 37,
                              //         ),
                              //       ),
                              //     ),
                              //     InkWell(
                              //       onTap: () {},
                              //       child: Googlecustomwidgett(
                              //         Image: Image.asset(
                              //           Assets.twitterlogo,
                              //           width: 37,
                              //         ),
                              //       ),
                              //     )
                              //   ],
                              // ),
                              // const SizedBox(height: 5),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  const Text(
                                    "Don't Have an account?",
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w400,
                                      color: Appcolors.pureWhite,
                                    ),
                                  ),
                                  TextButton(
                                    onPressed: () {
                                      Get.to(() => const CreateProfile());
                                    },
                                    child: const Text(
                                      "Register Now",
                                      style: TextStyle(
                                        color: Appcolors.yellowOrange,
                                        fontSize: 14,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(
                                height: 60,
                              ),
        
                              SizedBox(
                                height: 60,
                                child: Center(
                                  child: Image.asset(Assets.newLogo),
                                ),
                              ),
                            ],
                          ),
                        ),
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
