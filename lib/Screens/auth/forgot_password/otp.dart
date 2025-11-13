import 'package:bricksnmix/Controller/ForgotPasswordController.dart';
import 'package:bricksnmix/Controller/GetStartedPageController.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

class OtpScreen extends StatefulWidget {
  final String enteredEmailId;
  const OtpScreen({super.key, required this.enteredEmailId});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  final Getstartedpagecontroller getstartedpagecontroller =
      Get.put(Getstartedpagecontroller());
  final ForgotPasswordController forgotPasswordController =
      Get.put(ForgotPasswordController());
  final _formKey = GlobalKey<FormState>();
  final TextEditingController otpController = TextEditingController();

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
              const SizedBox(height: 160),
              Padding(
                padding: const EdgeInsets.only(
                  left: 20,
                  top: 20,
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
                          const SizedBox(height: 60),
                          const Text(
                            "Enter One-Time OTP",
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w400,
                              color: Appcolors.pureWhite,
                            ),
                          ),
                          const SizedBox(height: 10),
                          // Row(
                          //   crossAxisAlignment: CrossAxisAlignment.start,
                          //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          //   children: List.generate(6, (index) {
                          //     return SizedBox(
                          //       width: 50,
                          //       height: 50,
                          //       child: Center(
                          //         child: TextField(
                          //           maxLength: 1,
                          //           textAlign: TextAlign.center,
                          //           keyboardType: TextInputType.number,
                          //           style: const TextStyle(
                          //             fontSize: 16,
                          //             fontWeight: FontWeight.w500,
                          //             color: Appcolors.black,
                          //           ),
                          //           inputFormatters: [
                          //             FilteringTextInputFormatter.digitsOnly
                          //           ],
                          //           decoration: InputDecoration(
                          //             filled: true,
                          //             fillColor: Appcolors.pureWhite,
                          //             counterText: '',
                          //             errorStyle: const TextStyle(height: 0.1),
                          //             border: OutlineInputBorder(
                          //               borderRadius: BorderRadius.circular(8),
                          //             ),
                          //             focusedBorder: OutlineInputBorder(
                          //               borderSide: const BorderSide(
                          //                 color: Appcolors.pureWhite,
                          //               ),
                          //               borderRadius: BorderRadius.circular(8),
                          //             ),
                          //           ),
                          //           onChanged: (value) {
                          //             if (value.isNotEmpty) {
                          //               setState(() {
                          //                 otpValues[index] = value;
                          //               });
                          //               FocusScope.of(context).nextFocus();
                          //             } else {
                          //               FocusScope.of(context).previousFocus();
                          //             }
                          //           },
                          //         ),
                          //       ),
                          //     );
                          //   }),
                          // ),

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
                              activeColor: Appcolors.yellowOrange,
                              inactiveColor: Colors.grey,
                              selectedColor: Appcolors.yellowOrange,
                            ),
                            animationDuration:
                                const Duration(milliseconds: 300),
                            enableActiveFill: true,
                            onCompleted: (value) {},
                            onChanged: (value) {},
                          ),
                          const SizedBox(height: 15),
                          const Center(
                            child: Text(
                              'Didn’t get the OTP?',
                              style: TextStyle(
                                color: Appcolors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.normal,
                              ),
                            ),
                          ),
                          const SizedBox(height: 25),
                          Center(
                            child: InkWell(
                              onTap: () {
                                forgotPasswordController.postRequestOtp(
                                  widget.enteredEmailId,
                                  context,
                                );
                              },
                              child: const Text(
                                'Resend OTP via email',
                                style: TextStyle(
                                  color: Appcolors.white,
                                  fontSize: 13,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),

                          const SizedBox(height: 20),
                          SizedBox(
                            width: double.infinity,
                            height: 40,
                            child: Obx(
                              () => ElevatedButton(
                                onPressed: () async {
                                  if (_formKey.currentState!.validate() &&
                                      otpController.text.length == 6) {
                                    String otp = otpController.text;

                                    forgotPasswordController.postVerifyOtp(
                                      widget.enteredEmailId,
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
                                  backgroundColor: Appcolors.yellowOrange,
                                  foregroundColor: Appcolors.white,
                                  minimumSize: const Size(100, 30),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                                child:
                                    forgotPasswordController.isOtpLoading.isTrue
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

                          const SizedBox(height: 50),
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
