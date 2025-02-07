import 'package:bricksnmix/Controller/CreateProfileDetailController.dart';
import 'package:bricksnmix/Screens/auth/privacy_policy_page.dart';
import 'package:bricksnmix/Screens/auth/user_auth/Signup_Successful.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CompleteDetailsPage extends StatefulWidget {
  const CompleteDetailsPage({super.key});

  @override
  State<CompleteDetailsPage> createState() => _CompleteDetailsPageState();
}

class _CompleteDetailsPageState extends State<CompleteDetailsPage> {
  bool is_checked = false;
  bool passwordVisible = true;
  late final TextEditingController countryController;
  late final TextEditingController stateController;
  late final TextEditingController cityController;
  late final TextEditingController addressController;
  late final TextEditingController pincodeController;
  late final TextEditingController passwordController;
  late final TextEditingController confirmpasswordController;
  final GlobalKey<FormState> anFormKey = GlobalKey<FormState>();

  final List<String> countries = ["USA", "India", "Canada"];
  final List<String> states = ["California", "Texas", "Maharashtra"];
  final List<String> cities = ["Los Angeles", "Mumbai", "Toronto"];

  @override
  void dispose() {
    countryController.dispose();
    stateController.dispose();
    cityController.dispose();
    addressController.dispose();
    pincodeController.dispose();
    passwordController.dispose();
    confirmpasswordController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    countryController = TextEditingController();
    stateController = TextEditingController();
    cityController = TextEditingController();
    addressController = TextEditingController();
    pincodeController = TextEditingController();
    passwordController = TextEditingController();
    confirmpasswordController = TextEditingController();
  }

  @override
  Widget build(BuildContext context) {
    CreateProfileDetailsController createprofileController =
        Get.put(CreateProfileDetailsController());

    return Scaffold(
      backgroundColor: Appcolors.darkSpringGreen,
      body: Padding(
        padding: const EdgeInsets.all(25),
        child: SingleChildScrollView(
          child: Form(
            key: anFormKey,
            child: Column(
              children: [
                const SizedBox(height: 60),
                const Row(
                  children: [
                    Text(
                      "Complete your details",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                        color: Appcolors.pureWhite,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 25),
                _buildTextFieldDropdown(
                  controller: countryController,
                  label: "Country",
                  isReadOnly: true,
                  hintText: "Country",
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Required';
                    }
                    return null;
                  },
                  options: [
                    'USA',
                    'India',
                    'Canada',
                    "United Arab Emirates",
                    "United Kingdom",
                    "United States",
                    "Vatican City",
                    "Venezuela",
                  ],
                ),
                const SizedBox(height: 15),
                Row(
                  children: [
                    Expanded(
                      child: _buildTextFieldDropdown(
                        controller: stateController,
                        label: "State",
                        hintText: "State",
                        isReadOnly: true,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Required';
                          }
                          return null;
                        },
                        options: [
                          "Karnataka",
                          "Kerala",
                          "Madhya Pradesh",
                          "Maharashtra",
                          "Manipur",
                          "Meghalaya",
                          "Mizoram",
                          "Nagaland",
                          "Odisha",
                        ],
                      ),
                    ),
                    const SizedBox(width: 20),
                    Expanded(
                      child: _buildTextFieldDropdown(
                        controller: cityController,
                        label: "City",
                        hintText: "City",
                        isReadOnly: true,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Required';
                          }
                          return null;
                        },
                        options: [
                          'Palakkad',
                          'Pathanamthitta',
                          'Kannur',
                          'Kozhikkod',
                          'Wayanad',
                          'Thrivandrum'
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 15),
                _buildTextField(
                  controller: addressController,
                  label: "Address",
                  hintText: "Address",
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Required';
                    }
                    return null;
                  },
                  suffixIcon: null, // Remove the suffix icon
                ),
                const SizedBox(height: 15),
                _buildTextField(
                  controller: pincodeController,
                  label: "Pincode",
                  hintText: "000000",
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Pincode is required';
                    }
                    if (!RegExp(r'^\d{6}$').hasMatch(value)) {
                      return 'Pincode must be 6 digits';
                    }
                    return null;
                  },
                  suffixIcon: null, // Remove the suffix icon
                ),
                const SizedBox(height: 15),
                _buildTextField(
                  controller: passwordController,
                  label: "Password",
                  hintText: "******",
                  isPassword: true,
                  passwordVisible: passwordVisible,
                  toggleVisibility: () =>
                      setState(() => passwordVisible = !passwordVisible),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Password is required';
                    }
                    if (value.length < 8) {
                      return 'Password must be at least 8 characters';
                    }
                    return null;
                  },
                  suffixIcon: null, // Remove the suffix icon
                ),
                const SizedBox(height: 5),
                Align(
                  alignment: Alignment.bottomLeft,
                  child: RichText(
                    text: const TextSpan(
                      style: TextStyle(
                        fontSize: 10,
                        color: Appcolors.pureWhite,
                      ),
                      children: [
                        TextSpan(text: "Password must be minimum "),
                        TextSpan(
                          text: "8 characters",
                          style: TextStyle(
                            color: Appcolors.yellowOrange,
                          ),
                        ),
                        TextSpan(text: " including "),
                        TextSpan(
                          text: "uppercase",
                          style: TextStyle(
                            color: Appcolors.yellowOrange,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 15),
                _buildTextField(
                  controller: confirmpasswordController,
                  label: "Confirm Password",
                  hintText: "******",
                  isPassword: true,
                  passwordVisible: passwordVisible,
                  toggleVisibility: () =>
                      setState(() => passwordVisible = !passwordVisible),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Password is required';
                    }
                    if (value.length < 8) {
                      return 'Password must be at least 8 characters';
                    }
                    return null;
                  },
                  suffixIcon: null, // Remove the suffix icon
                ),
                const SizedBox(height: 15),
                Row(
                  children: [
                    Checkbox(
                      value: is_checked,
                      onChanged: (val) {
                        setState(() {
                          is_checked = val!;
                        });
                      },
                      activeColor: Appcolors.pureWhite,
                      checkColor: Appcolors.black,
                      side: const BorderSide(
                        color: Appcolors.pureWhite,
                        width: 1,
                      ),
                    ),
                    const Text(
                      "I understand the ",
                      style: TextStyle(
                        color: Appcolors.pureWhite,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        Get.to(const PrivacyPolicyPage());
                      },
                      child: const Text(
                        "terms & policy",
                        style: TextStyle(
                          color: Appcolors.yellowOrange,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 15),
                Obx(() {
                  return SizedBox(
                    width: double.infinity,
                    height: 40,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: is_checked
                            ? Appcolors.yellowOrange
                            : Appcolors.yellowOrange,
                        foregroundColor: Appcolors.pureWhite,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      onPressed: createprofileController.isLoading.isTrue
                          ? null
                          : () async {
                              // if (is_checked) {
                              //   if (anFormKey.currentState!.validate()) {
                              //     createprofileController.completeSignup(
                              //       countryController.text,
                              //       stateController.text,
                              //       cityController.text,
                              //       addressController.text,
                              //       pincodeController.text,
                              //     );
                              //   }
                              // } else {
                              //   ScaffoldMessenger.of(context)
                              //       .showSnackBar(const SnackBar(
                              //     content: Text(
                              //       "You must agree to the terms & policy",
                              //       style:
                              //           TextStyle(color: Appcolors.pureWhite),
                              //     ),
                              //     backgroundColor: Appcolors.red,
                              //   ));
                              // }
                              Get.offAll(() => const SignupSuccessfullPage());
                            },
                      child: createprofileController.isLoading.isTrue
                          ? const CircularProgressIndicator()
                          : const Text(
                              'Sign Up',
                              style: TextStyle(
                                fontSize: 15,
                                color: Appcolors.black,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                    ),
                  );
                }),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextFieldDropdown({
    required TextEditingController controller,
    required String label,
    required String hintText,
    required String? Function(String?) validator,
    bool isReadOnly = false,
    Widget? suffixIcon,
    TextInputType keyboardType = TextInputType.text,
    required List<String> options, // Options list for country/state/city
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              label,
              style: const TextStyle(
                color: Appcolors.pureWhite,
              ),
            ),
            const Text(
              "*",
              style: TextStyle(
                color: Appcolors.red,
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        SizedBox(
          height: 40,
          child: TextFormField(
            cursorColor: Appcolors.darkGreen,
            controller: controller,
            readOnly: isReadOnly,
            keyboardType: keyboardType,
            validator: validator,
            decoration: InputDecoration(
              contentPadding:
                  const EdgeInsets.symmetric(vertical: 16.0, horizontal: 10.0),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide.none,
              ),
              filled: true,
              fillColor: Appcolors.white,
              hintText: hintText,
              hintStyle: const TextStyle(fontSize: 12),
              errorStyle:
                  const TextStyle(height: 0.2, fontWeight: FontWeight.bold),
              suffixIcon: GestureDetector(
                onTap: () => _showDropdownDialog(context, options, controller),
                child: const Icon(Icons.arrow_drop_down,
                    color: Appcolors.textGrey),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hintText,
    required String? Function(String?) validator,
    bool isReadOnly = false,
    Widget? suffixIcon,
    TextInputType keyboardType = TextInputType.text,
    bool isPassword = false,
    bool passwordVisible = true,
    void Function()? toggleVisibility,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              label,
              style: const TextStyle(
                color: Appcolors.pureWhite,
              ),
            ),
            const Text(
              "*",
              style: TextStyle(
                color: Appcolors.red,
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        SizedBox(
          height: 40,
          child: TextFormField(
            obscureText: isPassword ? passwordVisible : false,
            cursorColor: Appcolors.darkGreen,
            controller: controller,
            readOnly: isReadOnly,
            keyboardType: keyboardType,
            validator: validator,
            decoration: InputDecoration(
              contentPadding:
                  const EdgeInsets.symmetric(vertical: 16.0, horizontal: 10.0),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide.none,
              ),
              filled: true,
              fillColor: Appcolors.white,
              hintText: hintText,
              hintStyle: const TextStyle(fontSize: 12),
              errorStyle: const TextStyle(height: 0.2),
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
    );
  }

  void _showDropdownDialog(BuildContext context, List<String> options,
      TextEditingController controller) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          child: Container(
            width:
                MediaQuery.of(context).size.width * 0.8, // 80% of screen width
            height: 300, // Fixed height for better visibility
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Select an option',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                Expanded(
                  child: ListView.builder(
                    shrinkWrap: true,
                    itemCount: options.length,
                    itemBuilder: (context, index) {
                      return ListTile(
                        title: Text(options[index]),
                        onTap: () {
                          controller.text =
                              options[index]; // Set selected value
                          Navigator.of(context).pop(); // Close the dialog
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
