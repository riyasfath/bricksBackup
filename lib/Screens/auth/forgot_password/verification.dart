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
  final Getstartedpagecontroller getstartedpagecontroller =
      Get.put(Getstartedpagecontroller());
  final ForgotPasswordController forgotPasswordController =
      Get.put(ForgotPasswordController());
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    var screenSize = MediaQuery.of(context).size;
    var width = screenSize.width;
    var height = screenSize.height;

    return Scaffold(
      backgroundColor: Appcolors.darkSpringGreen,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Appcolors.pureWhite),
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
          padding: EdgeInsets.symmetric(horizontal: width * 0.06),
          child: Column(
            children: [
              SizedBox(height: height * 0.03),
              // Container(
              //   width: width * 0.25,
              //   height: height * 0.12,
              //   decoration: BoxDecoration(
              //     color: Appcolors.backgroundsplash,
              //     borderRadius: BorderRadius.circular(20),
              //   ),
              //   child: ClipRRect(
              //     borderRadius: BorderRadius.circular(20),
              //     child: Image.asset(
              //       Assets.assetsYellowlogo,
              //       fit: BoxFit.cover,
              //     ),
              //   ),
              // ),
              // SizedBox(height: height * 0.02),
              // const Text(
              //   'Bricksnmix',
              //   style: TextStyle(
              //     fontSize: 20,
              //     fontWeight: FontWeight.bold,
              //   ),
              // ),
              // SizedBox(height: height * 0.05),
              const SizedBox(height: 100),
              Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Forgot Password ?",
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                        color: Appcolors.pureWhite,
                      ),
                    ),
                    const SizedBox(height: 50),
                    const Text(
                      "Enter new password",
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: Appcolors.pureWhite,
                      ),
                    ),
                    const SizedBox(height: 5),
                    SizedBox(
                      width: double.infinity,
                      height: 38,
                      child: TextFormField(
                        cursorColor: Appcolors.black,
                        controller: _passwordController,
                        decoration: const InputDecoration(
                          hintText: "password",
                          errorStyle: TextStyle(height: 0.1),
                          hintStyle: TextStyle(
                            fontSize: 12,
                            color: Appcolors.textcolor,
                          ),
                          filled: true,
                          fillColor: Appcolors.usertextfield,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.all(
                              Radius.circular(10),
                            ),
                            borderSide: BorderSide.none,
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Password is required *';
                          }

                          return null;
                        },
                      ),
                    ),
                    SizedBox(height: height * 0.03),
                    SizedBox(
                      width: double.infinity,
                      height: 45,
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
                                    fontSize: 16,
                                    color: Appcolors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 40),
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
