import 'package:bricksnmix/Controller/ChangePasswordController.dart';
import 'package:bricksnmix/Screens/profile/change_password/otp_verification_page.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class EmailEntryPage extends StatefulWidget {
  const EmailEntryPage({super.key});

  @override
  State<EmailEntryPage> createState() => _EmailEntryPageState();
}

class _EmailEntryPageState extends State<EmailEntryPage> {
  final ChangepasswordController changepasswordcontroller =
      Get.put(ChangepasswordController());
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
            top: 80,
            right: 30,
            bottom: 0,
          ),
          child: Column(
            children: [
              const SizedBox(height: 15),
              const SizedBox(height: 100),
              Form(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const Text(
                      "Change Password ?",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Appcolors.black,
                      ),
                    ),
                    const SizedBox(height: 35),
                    SizedBox(
                      width: double.infinity,
                      height: 40,
                      child: Obx(() => ElevatedButton(
                            onPressed: changepasswordcontroller.isLoading.value
                                ? null
                                : () async {
                                    await changepasswordcontroller.requestOtp();
                                  },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Appcolors.forestGreen,
                              foregroundColor: Appcolors.pureWhite,
                              minimumSize: const Size(100, 30),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            child: changepasswordcontroller.isLoading.value
                                ? const CircularProgressIndicator(
                                    color: Colors.white,
                                  )
                                : const Text(
                                    'Request OTP',
                                    style: TextStyle(
                                      fontSize: 15,
                                      color: Appcolors.pureWhite,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                          )),
                    ),
                    const SizedBox(height: 20),
                    Center(
                      child: RichText(
                        text: const TextSpan(
                          text: "OTP will be sent to this ",
                          style: TextStyle(
                            color: Appcolors.grey,
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                          ),
                          children: [
                            TextSpan(
                              text: "abcd@gmail.com",
                              style: TextStyle(
                                fontSize: 14,
                                color: Appcolors.green,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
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
