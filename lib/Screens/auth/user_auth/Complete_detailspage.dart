import 'package:bricksnmix/Controller/CreateProfileDetailController.dart';
import 'package:bricksnmix/Controller/dropdown_controller/countrystateController.dart';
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
  late final TextEditingController stateController;
  late final TextEditingController cityController;
  late final TextEditingController addressController;
  late final TextEditingController pincodeController;
  late final TextEditingController passwordController;
  late final TextEditingController confirmpasswordController;
  final GlobalKey<FormState> anFormKey = GlobalKey<FormState>();
  final CountryController countryController = Get.put(CountryController());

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
                SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          buildLabel("Country"),
                          SizedBox(
                            height: 40,
                            child: Obx(() {
                              return Container(
                                decoration: BoxDecoration(
                                  color: Appcolors.white,
                                  borderRadius: BorderRadius.circular(10),
                                  border:
                                      Border.all(color: Colors.grey.shade300),
                                ),
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 10),
                                child: DropdownButtonHideUnderline(
                                  child: DropdownButton<String>(
                                    isExpanded: true,
                                    value: countryController
                                            .selectedCountry.value.isEmpty
                                        ? null
                                        : countryController
                                            .selectedCountry.value,
                                    hint: const Text(
                                      "Country",
                                      style: TextStyle(fontSize: 12),
                                    ),
                                    items: countryController.countryList
                                        .map((country) {
                                      return DropdownMenuItem<String>(
                                        value: country.name,
                                        child: Text(
                                          country.name,
                                          style: const TextStyle(
                                            color: Appcolors.darkSpringGreen,
                                            fontSize: 13,
                                            fontWeight: FontWeight.w900,
                                          ),
                                        ),
                                      );
                                    }).toList(),
                                    onChanged: (String? newValue) {
                                      if (newValue != null) {
                                        countryController
                                            .selectCountry(newValue);
                                        countryController.selectedState.value =
                                            "";
                                        countryController.stateList.clear();
                                      }
                                    },
                                    dropdownColor: Appcolors.white,
                                  ),
                                ),
                              );
                            }),
                          ),
                        ],
                      ),
                      const SizedBox(height: 15),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Flexible(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                buildLabel("State"),
                                Obx(() {
                                  return Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Container(
                                        height: 40,
                                        decoration: BoxDecoration(
                                          color: Appcolors.white,
                                          borderRadius:
                                              BorderRadius.circular(10),
                                          border: Border.all(
                                              color: Colors.grey.shade300),
                                        ),
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 10),
                                        child: DropdownButtonHideUnderline(
                                          child: DropdownButton<String>(
                                            isExpanded: true,
                                            value: countryController
                                                    .selectedState.value.isEmpty
                                                ? null
                                                : countryController
                                                    .selectedState.value,
                                            hint: const Text(
                                              "State",
                                              style: TextStyle(
                                                  fontSize: 12,
                                                  color: Colors.grey),
                                            ),
                                            items: countryController.stateList
                                                .map((state) {
                                              return DropdownMenuItem<String>(
                                                value: state.name,
                                                child: Text(
                                                  state.name,
                                                  style: const TextStyle(
                                                    color: Appcolors
                                                        .darkSpringGreen,
                                                    fontSize: 13,
                                                    fontWeight: FontWeight.w900,
                                                  ),
                                                ),
                                              );
                                            }).toList(),
                                            onChanged: (String? newValue) {
                                              if (newValue != null) {
                                                countryController
                                                    .selectState(newValue);
                                              }
                                            },
                                            dropdownColor: Appcolors.white,
                                          ),
                                        ),
                                      ),
                                      if (countryController
                                          .selectedCountry.value.isEmpty)
                                        const Padding(
                                          padding:
                                              EdgeInsets.only(top: 5, left: 8),
                                          child: Text(
                                            "Please select a country",
                                            style: TextStyle(
                                              color: Appcolors.red,
                                              fontSize: 12,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        ),
                                    ],
                                  );
                                }),
                              ],
                            ),
                          ),
                          const SizedBox(width: 20),
                          // City Input Field
                          Flexible(
                            child: _buildTextField(
                              controller: cityController,
                              label: "City",
                              hintText: "City",
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Required';
                                }
                                return null;
                              },
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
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
                  suffixIcon: null,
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
                  suffixIcon: null,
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
                              //       countryController,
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

  Widget buildLabel(String text) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              text,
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
}
