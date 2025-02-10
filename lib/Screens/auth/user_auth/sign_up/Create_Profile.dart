import 'package:bricksnmix/Controller/CreateProfileController.dart';
import 'package:bricksnmix/Screens/auth/user_auth/sign_up/Organization_Details.dart';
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
  final TextEditingController firstnameController = TextEditingController();
  final TextEditingController lastnameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController mobileController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    firstnameController.dispose();
    lastnameController.dispose();
    emailController.dispose();
    mobileController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    CreateProfileController completesignupController =
        Get.put(CreateProfileController());

    return Scaffold(
      backgroundColor: Appcolors.darkSpringGreen,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 8),
        child: SingleChildScrollView(
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 150),
                const Text(
                  "Complete your profile",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w600,
                    color: Appcolors.pureWhite,
                  ),
                ),
                const SizedBox(height: 30),

                // First Name Field
                _buildTextField(
                  label: "First Name",
                  controller: firstnameController,
                  hintText: "Enter First Name",
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'First Name is required';
                    }
                    return null;
                  },
                ),

                const SizedBox(
                  height: 7,
                ),

                // Last Name Field
                _buildTextField(
                  label: "Last Name",
                  controller: lastnameController,
                  hintText: "Enter Last Name",
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Last Name is required';
                    }
                    return null;
                  },
                ),

                const SizedBox(
                  height: 7,
                ),
                // Email Field
                _buildTextField(
                  label: "Email ID",
                  controller: emailController,
                  hintText: "Enter Email",
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter your email';
                    }
                    if (!RegExp(r'^[a-zA-Z0-9_.+-]+@gmail\.com$')
                        .hasMatch(value.trim())) {
                      return 'Please enter a valid email with @gmail.com';
                    }
                    return null;
                  },
                ),
                const SizedBox(
                  height: 7,
                ),
                // Email Field
                _buildTextField(
                  label: "Mobile Number",
                  controller: mobileController,
                  hintText: "Enter Mobile Number",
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

                const SizedBox(height: 20),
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
                              {
                                if (formKey.currentState!.validate()) {
                                  Get.to(() => OrganizationDetails(
                                        firstnameController:
                                            firstnameController.text,
                                        lastnameController:
                                            lastnameController.text,
                                        emailIdController: emailController.text,
                                        mobileController: mobileController.text,
                                      ));
                                }
                              }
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
                const SizedBox(height: 10),
                // Row(
                //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                //   children: [
                //     const Text("Have an account?",
                //         style: TextStyle(color: Appcolors.pureWhite)),
                //     TextButton(
                //       onPressed: () => Get.offAll(() => const Login()),
                //       child: const Text("SIGN IN",
                //           style: TextStyle(
                //               color: Appcolors.yellowOrange,
                //               fontWeight: FontWeight.bold)),
                //     ),
                //   ],
                // ),
                const SizedBox(height: 50),
                SizedBox(
                  height: 50,
                  child: Center(child: Image.asset(Assets.bricksNewLogo)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required String label,
    required TextEditingController controller,
    required String hintText,
    bool isPassword = false,
    bool passwordVisible = true,
    void Function()? toggleVisibility,
    String? Function(String?)? validator,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                label,
                style: const TextStyle(
                  color: Appcolors.pureWhite,
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                ),
              ),
              const Text(
                "*",
                style: TextStyle(color: Appcolors.red),
              ),
            ],
          ),
          SizedBox(
            width: double.infinity,
            height: 40,
            child: TextFormField(
              obscureText: isPassword ? passwordVisible : false,
              controller: controller,
              validator: validator,
              decoration: InputDecoration(
                contentPadding: const EdgeInsets.symmetric(
                    vertical: 16.0, horizontal: 10.0),
                border: const OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(10)),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: Appcolors.pureWhite,
                hintText: hintText,
                hintStyle: const TextStyle(fontSize: 12),
                errorStyle: const TextStyle(
                  height: 0.4,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
                suffixIcon: isPassword
                    ? IconButton(
                        icon: Icon(passwordVisible
                            ? Icons.visibility_off
                            : Icons.visibility),
                        onPressed: toggleVisibility,
                      )
                    : null,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
