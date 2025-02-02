import 'package:bricksnmix/Controller/CreateProfileController.dart';
import 'package:bricksnmix/Screens/auth/user_auth/Organization_Details.dart';
import 'package:bricksnmix/Screens/auth/user_auth/login.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CreateProfile extends StatefulWidget {
  const CreateProfile({super.key});

  @override
  State<CreateProfile> createState() => _CreateProfileState();
}

class _CreateProfileState extends State<CreateProfile> {
  bool passwordVisible = true;
  bool confirmPasswordVisible = true;
  late final TextEditingController usernameController;
  late final TextEditingController firstnameController;
  late final TextEditingController lastnameController;
  late final TextEditingController emailController;
  late final TextEditingController passwordController;
  late final TextEditingController confirmPasswordController;
  final GlobalKey<FormState> anFormKey = GlobalKey<FormState>();

  @override
  void dispose() {
    usernameController.dispose();
    firstnameController.dispose();
    lastnameController.dispose();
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
    firstnameController = TextEditingController();
    lastnameController = TextEditingController();
    emailController = TextEditingController();
    passwordController = TextEditingController();
    confirmPasswordController = TextEditingController();
  }

  @override
  Widget build(BuildContext context) {
    CreateProfileController completesignupController =
        Get.put(CreateProfileController());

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
                      "Complete your profile",
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.w600,
                        color: Appcolors.pureWhite,
                      ),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 30,
                ),
                const Row(
                  children: [
                    Text(
                      "Username",
                      style: TextStyle(
                        color: Appcolors.pureWhite,
                      ),
                    ),
                    Text(
                      "*",
                      style: TextStyle(
                        color: Appcolors.red,
                      ),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 4,
                ),
                SizedBox(
                  width: double.infinity,
                  height: 40,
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
                  height: 10,
                ),
                const Row(
                  children: [
                    Text(
                      "First Name",
                      style: TextStyle(
                        color: Appcolors.pureWhite,
                      ),
                    ),
                    Text(
                      "*",
                      style: TextStyle(
                        color: Appcolors.red,
                      ),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 4,
                ),
                SizedBox(
                  width: double.infinity,
                  height: 40,
                  child: TextFormField(
                    obscureText: false,
                    controller: firstnameController,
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
                      hintText: "Enter First name",
                      hintStyle: TextStyle(fontSize: 13),
                      errorStyle: TextStyle(height: 0.2),
                    ),
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
                const Row(
                  children: [
                    Text(
                      "Last Name",
                      style: TextStyle(
                        color: Appcolors.pureWhite,
                      ),
                    ),
                    Text(
                      "*",
                      style: TextStyle(
                        color: Appcolors.red,
                      ),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 4,
                ),
                SizedBox(
                  width: double.infinity,
                  height: 40,
                  child: TextFormField(
                    obscureText: false,
                    controller: lastnameController,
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
                      hintText: "Enter Last name",
                      hintStyle: TextStyle(fontSize: 13),
                      errorStyle: TextStyle(height: 0.2),
                    ),
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
                const Row(
                  children: [
                    Text(
                      "Email ID",
                      style: TextStyle(
                        color: Appcolors.pureWhite,
                      ),
                    ),
                    Text(
                      "*",
                      style: TextStyle(
                        color: Appcolors.red,
                      ),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 4,
                ),
                SizedBox(
                  width: double.infinity,
                  height: 40,
                  child: TextFormField(
                    obscureText: false,
                    controller: emailController,
                    validator: (value) {
                      value = value?.trim();

                      if (value == null || value.isEmpty) {
                        return 'Please enter your email';
                      }
                      if (!RegExp(r'^[^@]+@gmail\.com$').hasMatch(value)) {
                        return 'Please enter a valid email with @gmail.com';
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
                  height: 10,
                ),
                const Row(
                  children: [
                    Text(
                      "Password",
                      style: TextStyle(
                        color: Appcolors.pureWhite,
                      ),
                    ),
                    Text(
                      "*",
                      style: TextStyle(
                        color: Appcolors.red,
                      ),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 4,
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
                  height: 10,
                ),
                const Row(
                  children: [
                    Text(
                      "Confirm Password",
                      style: TextStyle(
                        color: Appcolors.pureWhite,
                      ),
                    ),
                    Text(
                      "*",
                      style: TextStyle(
                        color: Appcolors.red,
                      ),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 4,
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
                  height: 20,
                ),
                Obx(() {
                  return SizedBox(
                    width: double.infinity,
                    height: 40,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Appcolors.yellowOrange,
                        foregroundColor: Appcolors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      onPressed: completesignupController.isLoading.isTrue
                          ? null
                          : () async {
                              // {
                              //   if (anFormKey.currentState!.validate()) {
                              //     completesignupController.postSignup(
                              //       usernameController.text,
                              //       firstnameController.text,
                              //       lastnameController.text,
                              //       emailController.text,
                              //       passwordController.text,
                              //       confirmPasswordController.text,
                              //     );
                              //   }
                              // }
                              Get.offAll(() => const OrganizationDetails());
                            },
                      child: completesignupController.isLoading.isTrue
                          ? const CircularProgressIndicator()
                          : const Text(
                              'Next',
                              style: TextStyle(
                                fontSize: 15,
                                color: Appcolors.black,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                    ),
                  );
                }),
                const SizedBox(
                  height: 10,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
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
