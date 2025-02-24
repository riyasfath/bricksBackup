import 'package:bricksnmix/Controller/CreateProfileController.dart';
import 'package:bricksnmix/Custom_Widget/customButtons/back_button.dart';
import 'package:bricksnmix/Custom_Widget/customButtons/colored_button.dart';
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
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
          child: SingleChildScrollView(
            child: Form(
              key: formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 100),
                  const Text(
                    "Complete your profile",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w600,
                      color: Appcolors.pureWhite,
                    ),
                  ),
                  const SizedBox(height: 20),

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
                    height: 5,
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
                    height: 5,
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
                    height: 5,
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

                  const SizedBox(height: 50),

                  ColoredButton(
                    text: "Next",
                    onPressed: () {
                      Get.to(() => OrganizationDetails(
                            firstnameController: firstnameController.text,
                            lastnameController: lastnameController.text,
                            emailIdController: emailController.text,
                            mobileController: mobileController.text,
                          ));
                    },
                    loading: completesignupController.isLoading.isTrue,
                    formKey: formKey,
                  ),

                  const SizedBox(height: 15),

                  CustomBackButton(
                    text: "Back",
                    onPressed: () => Get.back(),
                  ),
                ],
              ),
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
