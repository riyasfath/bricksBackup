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
  late final TextEditingController countryController;
  late final TextEditingController stateController;
  late final TextEditingController cityController;
  late final TextEditingController addressController;
  late final TextEditingController pincodeController;
  final GlobalKey<FormState> anFormKey = GlobalKey<FormState>();

  @override
  void dispose() {
    countryController.dispose();
    stateController.dispose();
    cityController.dispose();
    addressController.dispose();
    pincodeController.dispose();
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
  }

  @override
  Widget build(BuildContext context) {
    CreateProfileDetailsController createprofileController =
        Get.put(CreateProfileDetailsController());

    final anFormKey = GlobalKey<FormState>();
    return Scaffold(
      backgroundColor: Appcolors.darkSpringGreen,
      body: Padding(
        padding: const EdgeInsets.all(25),
        child: SingleChildScrollView(
          child: Form(
            key: anFormKey,
            child: Column(
              children: [
                const SizedBox(
                  height: 90,
                ),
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
                const SizedBox(
                  height: 25,
                ),
                const Row(
                  children: [
                    Text(
                      "Country",
                      style: TextStyle(
                        color: Appcolors.pureWhite,
                      ),
                    ),
                    Text(
                      "*",
                      style: TextStyle(
                        color: Appcolors.red,
                      ),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 4,
                ),
                SizedBox(
                  width: double.infinity,
                  height: 40,
                  child: TextFormField(
                    obscureText: false,
                    controller: countryController,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'required';
                      }
                      return null;
                    },
                    decoration: const InputDecoration(
                      contentPadding: EdgeInsets.symmetric(
                          vertical: 16.0, horizontal: 10.0),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(
                          Radius.circular(10),
                        ),
                        borderSide: BorderSide.none,
                      ),
                      filled: true,
                      fillColor: Appcolors.white,
                      hintText: "Country",
                      hintStyle: TextStyle(fontSize: 12),
                      errorStyle: TextStyle(height: 0.2),
                      suffixIcon: Icon(Icons.arrow_drop_down,
                          color: Appcolors.textGrey),
                    ),
                  ),
                ),
                const SizedBox(
                  height: 15,
                ),
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Row(
                            children: [
                              Text(
                                "State",
                                style: TextStyle(
                                  color: Appcolors.pureWhite,
                                ),
                              ),
                              Text(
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
                              controller: stateController,
                              readOnly: true,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Required';
                                }
                                return null;
                              },
                              onTap: () {},
                              decoration: InputDecoration(
                                contentPadding: const EdgeInsets.symmetric(
                                    vertical: 16.0, horizontal: 10.0),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: BorderSide.none,
                                ),
                                filled: true,
                                fillColor: Appcolors.white,
                                hintText: "State",
                                hintStyle: const TextStyle(fontSize: 12),
                                errorStyle: const TextStyle(
                                  height: 0.2,
                                ),
                                suffixIcon: const Icon(Icons.arrow_drop_down,
                                    color: Appcolors.textGrey),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 20),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Row(
                            children: [
                              Text(
                                "City",
                                style: TextStyle(
                                  color: Appcolors.pureWhite,
                                ),
                              ),
                              Text(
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
                              controller: cityController,
                              readOnly: true,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Required';
                                }
                                return null;
                              },
                              onTap: () {},
                              decoration: InputDecoration(
                                contentPadding: const EdgeInsets.symmetric(
                                    vertical: 16.0, horizontal: 10.0),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: BorderSide.none,
                                ),
                                filled: true,
                                fillColor: Appcolors.white,
                                hintText: "City",
                                hintStyle: const TextStyle(fontSize: 12),
                                errorStyle: const TextStyle(
                                    height: 0.8, color: Colors.red),
                                suffixIcon: const Icon(Icons.arrow_drop_down,
                                    color: Appcolors.textGrey),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 10,
                ),
                const Row(
                  children: [
                    Text(
                      "Address",
                      style: TextStyle(
                        color: Appcolors.pureWhite,
                      ),
                    ),
                    Text(
                      "*",
                      style: TextStyle(
                        color: Appcolors.red,
                      ),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 4,
                ),
                SizedBox(
                  width: double.infinity,
                  height: 40,
                  child: TextFormField(
                    obscureText: false,
                    controller: addressController,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'required';
                      }
                      return null;
                    },
                    decoration: const InputDecoration(
                      contentPadding: EdgeInsets.symmetric(
                          vertical: 16.0, horizontal: 10.0),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(
                          Radius.circular(10),
                        ),
                        borderSide: BorderSide.none,
                      ),
                      filled: true,
                      fillColor: Appcolors.white,
                      hintText: "Address",
                      hintStyle: TextStyle(fontSize: 12),
                      errorStyle: TextStyle(height: 0.2),
                    ),
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
                const Row(
                  children: [
                    Text(
                      "Pincode",
                      style: TextStyle(
                        color: Appcolors.pureWhite,
                      ),
                    ),
                    Text(
                      "*",
                      style: TextStyle(
                        color: Appcolors.red,
                      ),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 4,
                ),
                SizedBox(
                  width: double.infinity,
                  height: 40,
                  child: TextFormField(
                    controller: pincodeController,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Pincode is required';
                      }
                      if (!RegExp(r'^\d{6}$').hasMatch(value)) {
                        return 'Pincode must be 6 digits';
                      }
                      return null;
                    },
                    decoration: const InputDecoration(
                      contentPadding: EdgeInsets.symmetric(
                          vertical: 16.0, horizontal: 10.0),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(
                          Radius.circular(10),
                        ),
                        borderSide: BorderSide.none,
                      ),
                      filled: true,
                      fillColor: Appcolors.white,
                      hintText: "000000",
                      hintStyle: TextStyle(fontSize: 12),
                      errorStyle: TextStyle(height: 0.2),
                    ),
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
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
                    InkWell(
                      onTap: () {
                        Get.to(const PrivacyPolicyPage());
                      },
                      child: const Text(
                        "I understand the terms & policy",
                        style: TextStyle(
                          color: Appcolors.pureWhite,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    )
                  ],
                ),
                const SizedBox(
                  height: 10,
                ),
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
}
