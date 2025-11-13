import 'package:bricksnmix/Controller/auth_controllers/AuthController.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class NameScreen extends StatefulWidget {
  final String enteredEmailId;
  const NameScreen({super.key, required this.enteredEmailId});

  @override
  State<NameScreen> createState() => _NameScreenState();
}

class _NameScreenState extends State<NameScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final AuthController authController = Get.put(AuthController());

  @override
  void initState() {
    _nameController.clear();
    super.initState();
  }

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
                  padding: const EdgeInsets.only(left: 8.0),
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
              const SizedBox(height: 100),
              Padding(
                padding: const EdgeInsets.only(
                  left: 15,
                  right: 15,
                ),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 100),
                      SizedBox(
                        width: double.infinity,
                        height: 40,
                        child: TextFormField(
                          cursorColor: Appcolors.black,
                          controller: _nameController,
                          decoration: const InputDecoration(
                            hintText: "First Name",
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
                                Radius.circular(10),
                              ),
                              borderSide: BorderSide.none,
                            ),
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter first name';
                            }

                            return null;
                          },
                        ),
                      ),
                      const SizedBox(height: 30),
                      SizedBox(
                          width: double.infinity,
                          height: 40,
                          child: Obx(
                            () => ElevatedButton(
                              onPressed: authController.isNameLoading.isTrue
                                  ? null
                                  : () async {
                                      if (_formKey.currentState!.validate()) {
                                        authController.addNameForLogin(
                                          widget.enteredEmailId,
                                          _nameController.text,
                                          context,
                                        );
                                      } else {
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                          const SnackBar(
                                              content: Text("Invalid")),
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
                              child: authController.isNameLoading.isTrue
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
                          )),
                      const SizedBox(height: 150),
                      SizedBox(
                        height: 50,
                        child: Center(
                          child: Image.asset(Assets.newLogo),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
