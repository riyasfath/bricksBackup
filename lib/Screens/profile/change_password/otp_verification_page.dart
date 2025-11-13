import 'package:bricksnmix/Controller/profile_controller/ChangePasswordController.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

class OtpverificationPage extends StatefulWidget {
  final String registeredEmailId;
  const OtpverificationPage({
    super.key,
    required this.registeredEmailId,
  });

  @override
  State<OtpverificationPage> createState() => _OtpverificationPageState();
}

class _OtpverificationPageState extends State<OtpverificationPage> {
  bool passwordVisible = true;
  bool confirmPasswordVisible = true;
  final _formKey = GlobalKey<FormState>();
  final TextEditingController otpController = TextEditingController();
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
              const SizedBox(height: 50),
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
                          fontWeight: FontWeight.bold,
                          color: Appcolors.black,
                        ),
                      ),
                    ),
                    const SizedBox(height: 40),
                    const Text(
                      "Enter One-Time OTP",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Appcolors.textGrey,
                      ),
                    ),
                    const SizedBox(height: 10),
                    // OTP Input Fields
                    PinCodeTextField(
                      appContext: context,
                      length: 6,
                      controller: otpController,
                      keyboardType: TextInputType.number,
                      animationType: AnimationType.fade,
                      pinTheme: PinTheme(
                        shape: PinCodeFieldShape.box,
                        borderRadius: BorderRadius.circular(8),
                        fieldHeight: 48,
                        fieldWidth: 50,
                        activeFillColor: Appcolors.pureWhite,
                        inactiveFillColor: Appcolors.pureWhite,
                        selectedFillColor: Appcolors.pureWhite,
                        activeColor: Appcolors.forestGreen,
                        inactiveColor: Colors.grey,
                        selectedColor: Appcolors.forestGreen,
                      ),
                      animationDuration: const Duration(milliseconds: 300),
                      enableActiveFill: true,
                      onCompleted: (value) {},
                      onChanged: (value) {},
                    ),
                    const SizedBox(height: 30),
                    const Center(
                      child: Text(
                        'Didn’t get the OTP?',
                        style: TextStyle(
                          color: Appcolors.black,
                          fontSize: 12,
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                    ),
                    const SizedBox(height: 25),
                    Center(
                      child: InkWell(
                        onTap: () {
                          changepasswordcontroller.requestOtp(
                            widget.registeredEmailId,
                          );
                        },
                        child: const Text(
                          'Resend OTP via email',
                          style: TextStyle(
                            color: Appcolors.black,
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 25),
                    SizedBox(
                      width: double.infinity,
                      height: 40,
                      child: Obx(
                        () => ElevatedButton(
                          onPressed: () async {
                            if (_formKey.currentState!.validate() &&
                                otpController.text.length == 6) {
                              String otp = otpController.text;

                              await changepasswordcontroller.verifyOtp(
                                otp,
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
                            foregroundColor: Appcolors.white,
                            minimumSize: const Size(100, 30),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          child:
                              changepasswordcontroller.verifyOtpLoading.isTrue
                                  ? const CircularProgressIndicator()
                                  : const Text(
                                      'Verify',
                                      style: TextStyle(
                                        fontSize: 15,
                                        color: Appcolors.pureWhite,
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
