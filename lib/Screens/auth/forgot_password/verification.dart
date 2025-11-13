import 'package:bricksnmix/Controller/ForgotPasswordController.dart';
import 'package:bricksnmix/Controller/GetStartedPageController.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class VerificationScreen extends StatefulWidget {
  final String enteredEmailId;
  final String otp;
  const VerificationScreen(
      {super.key, required this.enteredEmailId, required this.otp});

  @override
  State<VerificationScreen> createState() => _VerificationScreenState();
}

class _VerificationScreenState extends State<VerificationScreen> {
  bool passwordVisible = true;
  final Getstartedpagecontroller getstartedpagecontroller =
      Get.put(Getstartedpagecontroller());
  final ForgotPasswordController forgotPasswordController =
      Get.put(ForgotPasswordController());
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Appcolors.darkSpringGreen,
      resizeToAvoidBottomInset: true,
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
              Align(
                alignment: Alignment.bottomLeft,
                child: Padding(
                  padding: const EdgeInsets.only(left: 5.0),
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
              const SizedBox(height: 150),
              Padding(
                padding: const EdgeInsets.only(
                  left: 20,
                  top: 40,
                  right: 20,
                  bottom: 0,
                ),
                child: Column(
                  children: [
                    Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "Forgot Password ?",
                            style: TextStyle(
                              fontSize: 25,
                              fontWeight: FontWeight.w600,
                              color: Appcolors.pureWhite,
                            ),
                          ),
                          const SizedBox(height: 40),
                          const Text(
                            "Enter new password",
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w400,
                              color: Appcolors.pureWhite,
                            ),
                          ),
                          const SizedBox(height: 5),
                          SizedBox(
                            width: double.infinity,
                            height: 40,
                            child: TextFormField(
                              controller: _passwordController,
                              obscureText: passwordVisible,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Password is required *';
                                }

                                return null;
                              },
                              decoration: InputDecoration(
                                contentPadding: const EdgeInsets.symmetric(
                                    vertical: 16.0, horizontal: 10.0),
                                filled: true,
                                fillColor: Appcolors.white,
                                border: const OutlineInputBorder(
                                  borderRadius: BorderRadius.all(
                                    Radius.circular(10),
                                  ),
                                  borderSide: BorderSide.none,
                                ),
                                hintText: "Enter New Password",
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
                            ),
                          ),
                          const SizedBox(height: 30),
                          SizedBox(
                            width: double.infinity,
                            height: 40,
                            child: Obx(
                              () => ElevatedButton(
                                onPressed: () async {
                                  if (_formKey.currentState!.validate()) {
                                    forgotPasswordController.postChangePassword(
                                      widget.enteredEmailId,
                                      widget.otp,
                                      _passwordController.text,
                                      context,
                                    );
                                  } else {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(content: Text("Invalid")),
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
                                child: forgotPasswordController
                                        .isNewPasswordLoading.isTrue
                                    ? const CircularProgressIndicator()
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
                          const SizedBox(height: 100),
                          SizedBox(
                            height: 50,
                            child: Center(
                              child: Image.asset(Assets.newLogo),
                            ),
                          ),
                        ],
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
