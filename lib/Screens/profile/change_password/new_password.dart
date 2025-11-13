import 'package:bricksnmix/Controller/profile_controller/ChangePasswordController.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class NewPasswordPage extends StatefulWidget {
  final String enteredOtp;
  const NewPasswordPage({super.key, required this.enteredOtp});

  @override
  State<NewPasswordPage> createState() => _NewPasswordPageState();
}

class _NewPasswordPageState extends State<NewPasswordPage> {
  bool passwordVisible = true;
  bool confirmPasswordVisible = true;
  final ChangepasswordController changepasswordcontroller =
      Get.put(ChangepasswordController());

  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Appcolors.pureWhite,
      appBar: AppBar(
        title: const Text(
          "Change Password",
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Appcolors.black,
          ),
        ),
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            color: Appcolors.black,
          ),
          onPressed: () {
            Get.back();
          },
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      resizeToAvoidBottomInset: true,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(
            left: 30,
            top: 60,
            right: 30,
            bottom: 0,
          ),
          child: Column(
            children: [
              const SizedBox(height: 100),
              Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Center(
                      child: Text(
                        "Change Password ?",
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w600,
                          color: Appcolors.black,
                        ),
                      ),
                    ),
                    const SizedBox(height: 50),
                    const Row(
                      children: [
                        Text(
                          "Enter new password",
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w400,
                            color: Appcolors.black,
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
                          if (!RegExp(r'[!@#$%^&*(),.?":{}|<>]')
                              .hasMatch(value)) {
                            return 'Password must contain at least one special character';
                          }

                          return null;
                        },
                        decoration: InputDecoration(
                          contentPadding: const EdgeInsets.symmetric(
                              vertical: 16.0, horizontal: 10.0),
                          border: const OutlineInputBorder(
                            borderRadius: BorderRadius.all(
                              Radius.circular(6),
                            ),
                            borderSide: BorderSide(color: Appcolors.grey),
                          ),
                          focusedBorder: const OutlineInputBorder(
                            borderRadius: BorderRadius.all(
                              Radius.circular(6),
                            ),
                            borderSide:
                                BorderSide(color: Appcolors.green, width: 2),
                          ),
                          filled: true,
                          fillColor: Appcolors.pureWhite,
                          hintText: "Enter New Password",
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
                    const Row(
                      children: [
                        Text(
                          "Confirm Password",
                          style: TextStyle(
                            color: Appcolors.black,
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
                            borderSide: BorderSide(color: Appcolors.grey),
                          ),
                          focusedBorder: const OutlineInputBorder(
                            borderRadius: BorderRadius.all(
                              Radius.circular(6),
                            ),
                            borderSide:
                                BorderSide(color: Appcolors.green, width: 2),
                          ),
                          filled: true,
                          fillColor: Appcolors.pureWhite,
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
                                confirmPasswordVisible =
                                    !confirmPasswordVisible;
                              });
                            },
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 45),
                    SizedBox(
                      width: double.infinity,
                      height: 40,
                      child: Obx(
                        () => ElevatedButton(
                          onPressed: () async {
                            if (_formKey.currentState!.validate()) {
                              changepasswordcontroller.changePassword(
                                passwordController.text,
                                confirmPasswordController.text,
                                widget.enteredOtp,
                                context,
                              );
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text("Invalid")),
                              );
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Appcolors.forestGreen,
                            foregroundColor: Appcolors.pureWhite,
                            minimumSize: const Size(100, 30),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          child: changepasswordcontroller.changeLoading.isTrue
                              ? const CircularProgressIndicator()
                              : const Text(
                                  'Change Password',
                                  style: TextStyle(
                                    fontSize: 15,
                                    color: Appcolors.white,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 50),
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
