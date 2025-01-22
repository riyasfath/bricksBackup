import 'package:bricksnmix/Controller/GetStartedPageController.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:hive/hive.dart';

class UserInfoScreen extends StatefulWidget {
  const UserInfoScreen({super.key});

  @override
  State<UserInfoScreen> createState() => _UserInfoScreenState();
}

class _UserInfoScreenState extends State<UserInfoScreen> {
  final Getstartedpagecontroller getstartedpagecontroller =
      Get.put(Getstartedpagecontroller());
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    var screenSize = MediaQuery.of(context).size;
    var width = screenSize.width;
    var height = screenSize.height;

    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: width * 0.06),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: width * 0.30,
                  height: height * 0.15,
                  decoration: BoxDecoration(
                    color: Appcolors.logobackgroundgreen,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: SizedBox(
                      width: width * 0.5,
                      height: height * 0.5,
                      child: Image.asset(
                        Assets.assetslogo,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: height * 0.03),
                // const Text(
                //   'Bricksnmix',
                //   style: TextStyle(
                //     fontSize: 28,
                //     fontWeight: FontWeight.w900,
                //   ),
                // ),
                SizedBox(height: height * 0.01),
                Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Email",
                        style: TextStyle(
                          color: Appcolors.textcolor,
                        ),
                      ),
                      SizedBox(height: height * 0.01),
                      TextFormField(
                        cursorColor: Appcolors.black,
                        controller: _emailController,
                        decoration: const InputDecoration(
                          contentPadding: EdgeInsets.symmetric(
                            vertical: 16.0,
                            horizontal: 5.0,
                          ),
                          filled: true,
                          fillColor: Appcolors.white,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.all(
                              Radius.circular(10),
                            ),
                            borderSide: BorderSide.none,
                          ),
                        ),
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
                      ),
                      SizedBox(height: height * 0.02),
                      const Text(
                        "Phone Number",
                        style: TextStyle(
                          color: Appcolors.textcolor,
                        ),
                      ),
                      SizedBox(height: height * 0.01),
                      TextFormField(
                        cursorColor: Appcolors.black,
                        controller: _phoneController,
                        decoration: const InputDecoration(
                          contentPadding: EdgeInsets.symmetric(
                            vertical: 16.0,
                            horizontal: 5.0,
                          ),
                          filled: true,
                          fillColor: Appcolors.white,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.all(
                              Radius.circular(10),
                            ),
                            borderSide: BorderSide.none,
                          ),
                        ),
                        keyboardType: TextInputType.phone,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your phone number';
                          }
                          if (value.length != 10 ||
                              !RegExp(r'^[0-9]+$').hasMatch(value)) {
                            return 'Please enter a valid 10-digit phone number';
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: height * 0.02),
                      SizedBox(
                        width: double.infinity,
                        height: height * 0.07,
                        child: Obx(
                          () => ElevatedButton(
                            onPressed: () async {
                              if (_formKey.currentState!.validate()) {
                                var box = await Hive.openBox('userBox');
                                box.put('email', _emailController.text);
                                box.put('phone', _phoneController.text);

                                getstartedpagecontroller.tempUserRegister(
                                  _emailController.text,
                                  _phoneController.text,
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
                            child: getstartedpagecontroller
                                    .exploreButtonLoading.isTrue
                                ? const CircularProgressIndicator()
                                : const Text(
                                    'Explore Bricksnmix',
                                    style: TextStyle(
                                      fontSize: 16,
                                      color: Appcolors.white,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                          ),
                        ),
                      ),
                    ],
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
