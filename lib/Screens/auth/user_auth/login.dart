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

    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: Appcolors.darkSpringGreen,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.only(
            left: 15,
            right: 15,
            top: 30,
            bottom: MediaQuery.of(context).viewInsets.bottom + 30,
          ),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: Appcolors.pureWhite,
                width: 2.0,
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
              child: Form(
                key: anFormKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Back button
                    Align(
                      alignment: Alignment.topLeft,
                      child: IconButton(
                        icon: const Icon(
                          Icons.arrow_back,
                          color: Appcolors.pureWhite,
                        ),
                        onPressed: () => Get.back(),
                      ),
                    ),

                    const SizedBox(height: 10),

                    // Title
                    const Text(
                      "Sign In",
                      style: TextStyle(
                        fontSize: 25,
                        color: Appcolors.pureWhite,
                        fontWeight: FontWeight.w700,
                      ),
                    ),

                    const SizedBox(height: 40),

                    // Email field
                    TextFormField(
                      controller: emailController,
                      keyboardType: TextInputType.emailAddress,
                      style: const TextStyle(
                        color: Appcolors.black,
                        fontSize: 14,
                        height:
                            1.5, // ✅ allows enough vertical space for long text
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'required';
                        }
                        return null;
                      },
                      decoration: const InputDecoration(
                        hintText: "Email ID",
                        filled: true,
                        fillColor: Appcolors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.all(Radius.circular(10)),
                          borderSide: BorderSide.none,
                        ),
                        isDense: false, // ✅ ensure TextField has natural height
                        contentPadding: EdgeInsets.symmetric(
                            vertical: 18,
                            horizontal: 12), // ✅ more breathing room
                        errorStyle: TextStyle(height: 0.1),
                        hintStyle: TextStyle(
                          fontSize: 13,
                          color: Appcolors.textcolor,
                        ),
                      ),
                      textAlignVertical: TextAlignVertical
                          .center, // ✅ keeps text aligned properly
                    ),

                    const SizedBox(height: 20),

                    // Password field
                    TextFormField(
                      controller: passwordController,
                      obscureText: passwordVisible,
                      style: const TextStyle(
                        color: Appcolors.black,
                        fontSize: 14,
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'required';
                        }
                        return null;
                      },
                      decoration: InputDecoration(
                        hintText: "Password",
                        filled: true,
                        fillColor: Appcolors.white,
                        border: const OutlineInputBorder(
                          borderRadius: BorderRadius.all(Radius.circular(10)),
                          borderSide: BorderSide.none,
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                            vertical: 14, horizontal: 12),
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

                    const SizedBox(height: 10),

                    // Forgot Password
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

                    const SizedBox(height: 20),

                    // Sign In button
                    Obx(
                      () => SizedBox(
                        width: double.infinity,
                        height: 45,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Appcolors.yellowOrange,
                            foregroundColor: Appcolors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          onPressed: loginController.loading.isTrue
                              ? null
                              : () async {
                                  if (anFormKey.currentState!.validate()) {
                                    loginController.postLogin(
                                      emailController.text,
                                      passwordController.text,
                                      context,
                                    );
                                  }
                                },
                          child: loginController.loading.isTrue
                              ? const SizedBox(
                                  height: 20,
                                  width: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: Appcolors.black,
                                  ),
                                )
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

                    const SizedBox(height: 20),

                    // Register Now
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Flexible(
                          child: Text(
                            "Don't Have an account?",
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                              color: Appcolors.pureWhite,
                            ),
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

                    const SizedBox(height: 30),

                    // Logo
                    Center(
                      child: Image.asset(
                        Assets.newLogo,
                        height: 60,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
