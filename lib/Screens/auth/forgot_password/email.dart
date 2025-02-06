import 'package:bricksnmix/Controller/ForgotPasswordController.dart';
import 'package:bricksnmix/Controller/GetStartedPageController.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class EmailScreenSection extends StatefulWidget {
  const EmailScreenSection({super.key});

  @override
  State<EmailScreenSection> createState() => _EmailScreenSectionState();
}

class _EmailScreenSectionState extends State<EmailScreenSection> {
  final Getstartedpagecontroller getstartedpagecontroller =
      Get.put(Getstartedpagecontroller());
  final ForgotPasswordController forgotPasswordController =
      Get.put(ForgotPasswordController());
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();

  @override
  void initState() {
    _emailController.clear();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Appcolors.darkSpringGreen,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            color: Appcolors.pureWhite,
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
              // Container(
              //   width: 80,
              //   height: 80,
              //   decoration: BoxDecoration(
              //     color: Appcolors.logobackgroundgreen,
              //     borderRadius: BorderRadius.circular(20),
              //   ),
              //   child: ClipRRect(
              //     borderRadius: BorderRadius.circular(20),
              //     child: Image.asset(
              //       Assets.assetslogo,
              //       fit: BoxFit.cover,
              //     ),
              //   ),
              // ),
              // const SizedBox(height: 20),
              // const Text(
              //   'Bricksnmix',
              //   style: TextStyle(
              //     fontSize: 20,
              //     fontWeight: FontWeight.w900,
              //   ),
              // ),
              const SizedBox(height: 100),
              Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Forgot Password ?",
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Appcolors.pureWhite,
                      ),
                    ),
                    const SizedBox(height: 5),
                    const Text(
                      "Enter your Email ID",
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: Appcolors.pureWhite,
                      ),
                    ),
                    const SizedBox(height: 50),
                    const Text(
                      "Email ID",
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: Appcolors.pureWhite,
                      ),
                    ),
                    const SizedBox(
                      height: 5,
                    ),
                    SizedBox(
                      width: double.infinity,
                      height: 40,
                      child: TextFormField(
                        cursorColor: Appcolors.black,
                        controller: _emailController,
                        decoration: const InputDecoration(
                          hintText: "Enter Your Email Id",
                          errorStyle: TextStyle(
                            height: 0.1,
                          ),
                          hintStyle: TextStyle(
                            fontSize: 13,
                            color: Appcolors.textcolor,
                          ),
                          filled: true,
                          fillColor: Appcolors.pureWhite,
                          contentPadding: EdgeInsets.symmetric(
                            vertical: 16.0,
                            horizontal: 10.0,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.all(
                              Radius.circular(6),
                            ),
                            borderSide: BorderSide.none,
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your email';
                          }
                          if (!RegExp(r'^[^@]+@gmail\.com$').hasMatch(value)) {
                            return 'Please enter a valid email';
                          }
                          return null;
                        },
                      ),
                    ),
                    const SizedBox(height: 35),
                    SizedBox(
                      width: double.infinity,
                      height: 40,
                      child: Obx(
                        () => ElevatedButton(
                          onPressed: () async {
                            if (_formKey.currentState!.validate()) {
                              forgotPasswordController.postRequestOtp(
                                _emailController.text,
                                context,
                              );
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text("Invalid")),
                              );
                            }
                            // Navigator.push(
                            //   context,
                            //   MaterialPageRoute(
                            //       builder: (context) => OtpScreen(    // Given for Screen checking purpose
                            //             enteredEmailId: '',
                            //           )),
                            // );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Appcolors.yellowOrange,
                            foregroundColor: Appcolors.pureWhite,
                            minimumSize: const Size(100, 30),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          child: forgotPasswordController.isLoading.isTrue
                              ? const CircularProgressIndicator()
                              : const Text(
                                  'Confirm',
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
