import 'package:bricksnmix/Controller/CreateAccountController.dart';
import 'package:bricksnmix/Screens/auth/privacy_policy_page.dart';
import 'package:bricksnmix/Screens/auth/user_auth/login.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CreateAccount extends StatefulWidget {
  const CreateAccount({super.key});

  @override
  State<CreateAccount> createState() => _CreateAccountState();
}

class _CreateAccountState extends State<CreateAccount> {
  bool is_checked = false;
  bool passwordVisible = true;
  bool confirmPasswordVisible = true;
  late final TextEditingController usernameController;
  late final TextEditingController emailController;
  late final TextEditingController passwordController;
  late final TextEditingController confirmPasswordController;
  final GlobalKey<FormState> anFormKey = GlobalKey<FormState>();

  @override
  void dispose() {
    usernameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();

    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    passwordVisible = true;
    confirmPasswordVisible = true;
    usernameController = TextEditingController();
    emailController = TextEditingController();
    passwordController = TextEditingController();
    confirmPasswordController = TextEditingController();
  }

  @override
  Widget build(BuildContext context) {
    CreateAccountController signupController =
        Get.put(CreateAccountController());

    final anFormKey = GlobalKey<FormState>();
    return Scaffold(
      backgroundColor: Appcolors.darkSpringGreen,
      body: Padding(
        padding: const EdgeInsets.only(left: 30, right: 30, top: 8, bottom: 8),
        child: SingleChildScrollView(
          child: Form(
            key: anFormKey,
            child: Column(
              children: [
                const SizedBox(
                  height: 90,
                ),
                const Row(
                  children: [
                    Text(
                      "Create your account",
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.w700,
                        color: Appcolors.pureWhite,
                      ),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 30,
                ),
                Row(
                  children: [
                    Text(
                      "Username",
                      style: const TextStyle(
                          color: Appcolors.pureWhite,
                          fontWeight: FontWeight.w400),
                      textScaler: TextScaler.linear(
                        MediaQuery.of(context).textScaler.scale(1.0),
                      ),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 5,
                ),
                SizedBox(
                  width: double.infinity,
                  height: 40, // Increased height to accommodate error messages
                  child: TextFormField(
                    obscureText: false,
                    controller: usernameController,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'required';
                      }
                      return null;
                    },
                    decoration: const InputDecoration(
                      contentPadding: EdgeInsets.symmetric(
                          vertical: 16.0, horizontal: 10.0),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(
                          Radius.circular(10),
                        ),
                        borderSide: BorderSide.none,
                      ),
                      filled: true,
                      fillColor: Appcolors.white,
                      hintText: "Enter Username",
                      hintStyle: TextStyle(fontSize: 13),
                      errorStyle: TextStyle(height: 0.2),
                    ),
                  ),
                ),

                const SizedBox(
                  height: 15,
                ),

                Row(
                  children: [
                    Text(
                      "Email",
                      style: const TextStyle(
                          color: Appcolors.pureWhite,
                          fontWeight: FontWeight.w400),
                      textScaler: TextScaler.linear(
                        MediaQuery.of(context).textScaler.scale(1.0),
                      ),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 5,
                ),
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
                          vertical: 16.0, horizontal: 10.0),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(
                          Radius.circular(10),
                        ),
                        borderSide: BorderSide.none,
                      ),
                      filled: true,
                      fillColor: Appcolors.white,
                      hintText: "Enter Email",
                      hintStyle: TextStyle(fontSize: 13),
                      errorStyle: TextStyle(height: 0.2),
                    ),
                  ),
                ),
                const SizedBox(
                  height: 15,
                ),

                Row(
                  children: [
                    Text(
                      "Password",
                      style: const TextStyle(
                          color: Appcolors.pureWhite,
                          fontWeight: FontWeight.w400),
                      textScaler: TextScaler.linear(
                        MediaQuery.of(context).textScaler.scale(1.0),
                      ),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 5,
                ),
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

                      if (value.length < 8) {
                        return 'minimum 8 digits required';
                      }

                      if (RegExp(r'^[0-9]+$').hasMatch(value)) {
                        return 'password cannot contain only numeric values';
                      }
                      if (!RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(value)) {
                        return 'Password must contain at least one special character';
                      }

                      return null;
                    },
                    decoration: InputDecoration(
                      contentPadding: const EdgeInsets.symmetric(
                          vertical: 16.0, horizontal: 10.0),
                      border: const OutlineInputBorder(
                        borderRadius: BorderRadius.all(
                          Radius.circular(10),
                        ),
                        borderSide: BorderSide.none,
                      ),
                      filled: true,
                      fillColor: Appcolors.white,
                      hintText: "Enter Password",
                      hintStyle: const TextStyle(fontSize: 13),
                      errorStyle: const TextStyle(height: 0.2),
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
                  ),
                ),
                const SizedBox(
                  height: 15,
                ),
                Row(
                  children: [
                    Text(
                      "Confirm Password",
                      style: const TextStyle(
                          color: Appcolors.pureWhite,
                          fontWeight: FontWeight.w400),
                      textScaler: TextScaler.linear(
                        MediaQuery.of(context).textScaler.scale(1.0),
                      ),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 5,
                ),
                SizedBox(
                  width: double.infinity,
                  height: 40,
                  child: TextFormField(
                    obscureText: confirmPasswordVisible,
                    controller: confirmPasswordController,
                    onChanged: (value) {
                      confirmPasswordController.text = value;
                    },
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'required';
                      }
                      if (value != passwordController.text) {
                        return 'Confirm password not matching';
                      }

                      return null;
                    },
                    decoration: InputDecoration(
                      contentPadding: const EdgeInsets.symmetric(
                          vertical: 16.0, horizontal: 10.0),
                      border: const OutlineInputBorder(
                        borderRadius: BorderRadius.all(
                          Radius.circular(10),
                        ),
                        borderSide: BorderSide.none,
                      ),
                      filled: true,
                      fillColor: Appcolors.white,
                      hintText: "Enter Confirm Password",
                      hintStyle: const TextStyle(fontSize: 13),
                      errorStyle: const TextStyle(height: 0.2),
                      suffixIcon: IconButton(
                        icon: Icon(
                          confirmPasswordVisible
                              ? Icons.visibility_off
                              : Icons.visibility,
                        ),
                        onPressed: () {
                          setState(() {
                            confirmPasswordVisible = !confirmPasswordVisible;
                          });
                        },
                      ),
                    ),
                  ),
                ),

                const SizedBox(
                  height: 5,
                ),

                Row(
                  children: [
                    Checkbox(
                      value: is_checked,
                      onChanged: (val) {
                        setState(() {
                          is_checked = val!;
                        });
                      },
                      activeColor: Appcolors.pureWhite,
                      checkColor: Appcolors.black,
                      side: const BorderSide(
                        color: Appcolors.pureWhite,
                        width: 1,
                      ),
                    ),
                    const Text(
                      " I understand the ",
                      style: TextStyle(
                        color: Appcolors.pureWhite,
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        Get.to(const PrivacyPolicyPage());
                      },
                      child: const Text(
                        "terms & policy",
                        style: TextStyle(
                          color: Appcolors.yellowOrange,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    )
                  ],
                ),

                const SizedBox(
                  height: 20,
                ),

                Obx(() {
                  return SizedBox(
                    width: double.infinity,
                    height: 40,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: is_checked
                            ? Appcolors.yellowOrange
                            : Appcolors.yellowOrange,
                        foregroundColor: Appcolors.pureWhite,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      onPressed: signupController.isLoading.isTrue
                          ? null
                          : () async {
                              if (is_checked) {
                                if (anFormKey.currentState!.validate()) {
                                  signupController.postSignup(
                                    usernameController.text,
                                    emailController.text,
                                    passwordController.text,
                                    confirmPasswordController.text,
                                  );
                                }
                              } else {
                                ScaffoldMessenger.of(context)
                                    .showSnackBar(const SnackBar(
                                  content: Text(
                                    "You must agree to the terms & policy",
                                    style:
                                        TextStyle(color: Appcolors.pureWhite),
                                  ),
                                  backgroundColor: Appcolors.red,
                                ));
                              }
                            },
                      child: signupController.isLoading.isTrue
                          ? const CircularProgressIndicator()
                          : const Text(
                              'SIGN UP',
                              style: TextStyle(
                                fontSize: 15,
                                color: Appcolors.pureWhite,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                    ),
                  );
                }),
                const SizedBox(
                  height: 10,
                ),

                // const Text("or sign up with"),
                // const SizedBox(
                //   height: 15,
                // ),
                // Row(
                //   children: [
                //     const SizedBox(
                //       width: 20,
                //     ),
                //     Googlecustomwidgett(
                //       Image: Image.asset(
                //         Assets.googlelogo,
                //         width: 37,
                //       ),
                //     ),
                //     Googlecustomwidgett(
                //       Image: Image.asset(
                //         Assets.facebooklogo,
                //         width: 37,
                //       ),
                //     ),
                //     Googlecustomwidgett(
                //       Image: Image.asset(
                //         Assets.twitterlogo,
                //         width: 37,
                //       ),
                //     )
                //   ],
                // ),
                Row(
                  children: [
                    const SizedBox(
                      width: 80,
                    ),
                    const Text(
                      "Have an account?",
                      style: TextStyle(color: Appcolors.pureWhite),
                    ),
                    TextButton(
                      onPressed: () {
                        Get.offAll(() => const Login());
                      },
                      child: const Text(
                        "SIGN IN ",
                        style: TextStyle(
                          color: Appcolors.yellowOrange,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(
                  height: 15,
                ),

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
    );
  }
}
