import 'dart:async';
import 'package:bricksnmix/Screens/auth/user_auth/sign_up/Complete_detailspage.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OrganizationDetails extends StatefulWidget {
  final String firstnameController;
  final String lastnameController;
  final String emailIdController;
  final String mobileController;
  const OrganizationDetails({
    super.key,
    required this.firstnameController,
    required this.lastnameController,
    required this.emailIdController,
    required this.mobileController,
  });
  @override
  State<OrganizationDetails> createState() => _OrganizationDetailsState();
}

class _OrganizationDetailsState extends State<OrganizationDetails> {
  bool is_checked = false;
  bool showError = false;
  bool isMessageVisible = false;
  final TextEditingController organizationNameController =
      TextEditingController();
  final TextEditingController licenseController = TextEditingController();
  final TextEditingController bankNameController = TextEditingController();
  final TextEditingController accountNumberController = TextEditingController();
  final TextEditingController ifscController = TextEditingController();
  final TextEditingController taxNumberController = TextEditingController();
  final TextEditingController organizationAddressController =
      TextEditingController();
  final TextEditingController locationController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    organizationNameController.dispose();
    licenseController.dispose();
    bankNameController.dispose();
    accountNumberController.dispose();
    ifscController.dispose();
    taxNumberController.dispose();
    organizationAddressController.dispose();
    locationController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        setState(() {
          isMessageVisible = true;
        });
      }
      Timer(const Duration(seconds: 3), () {
        if (mounted) {
          setState(() {
            isMessageVisible = false;
          });
        }
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Appcolors.darkSpringGreen,
      body: Padding(
        padding: const EdgeInsets.all(25),
        child: SingleChildScrollView(
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 60),
                const Text(
                  "Organization Details",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w600,
                    color: Appcolors.pureWhite,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Transform.scale(
                      scale: 0.8,
                      child: Checkbox(
                        value: is_checked,
                        onChanged: (val) {
                          setState(() {
                            is_checked = val!;
                            showError = false;
                          });
                        },
                        activeColor: Appcolors.yellowOrange,
                        checkColor: Appcolors.black,
                        side: const BorderSide(
                          color: Appcolors.yellowOrange,
                          width: 1,
                        ),
                      ),
                    ),
                    const Expanded(
                      child: Text(
                        "If you are representing an organization, fill these details",
                        style: TextStyle(
                          color: Appcolors.yellowOrange,
                          fontWeight: FontWeight.w600,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ],
                ),
                if (showError)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 5),
                    child: Text(
                      "Please tick the box to enter details",
                      style: TextStyle(color: Appcolors.red, fontSize: 12),
                    ),
                  ),
                const SizedBox(height: 10),
                buildInputField(
                  "Organization Name",
                  "Name",
                  organizationNameController,
                  (value) {
                    if (value == null || value.isEmpty) {
                      return 'Organization Name is required';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 5),
                buildInputField(
                  "License Number",
                  "License Number",
                  licenseController,
                  (value) {
                    if (value == null || value.isEmpty) {
                      return 'License is required';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 5),
                // buildInputField(
                //   "Bank Name",
                //   "Bank Name",
                //   bankNameController,
                //   (value) {
                //     if (value == null || value.isEmpty) {
                //       return 'Bank Name is required';
                //     }
                //     return null;
                //   },
                // ),
                // const SizedBox(height: 5),
                // buildInputField(
                //   "Account Number",
                //   "Account Number",
                //   accountNumberController,
                //   (value) {
                //     if (value == null || value.isEmpty) {
                //       return 'Account Number is required';
                //     }
                //     return null;
                //   },
                // ),
                // const SizedBox(height: 5),
                // buildInputField(
                //   "IFSC Code",
                //   "IFSC Code",
                //   ifscController,
                //   (value) {
                //     if (value == null || value.isEmpty) {
                //       return 'IFSC Code is required';
                //     }
                //     return null;
                //   },
                // ),
                // const SizedBox(height: 5),
                // buildInputField(
                //   "Tax Number",
                //   "Tax",
                //   taxNumberController,
                //   (value) {
                //     if (value == null || value.isEmpty) {
                //       return 'Tax Number is required';
                //     }
                //     return null;
                //   },
                // ),
                // const SizedBox(height: 5),
                buildInputField(
                  "Organization Address",
                  "Address",
                  organizationAddressController,
                  (value) {
                    if (value == null || value.isEmpty) {
                      return 'Organization Address is required';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 5),
                buildInputField(
                  "Location",
                  "Location",
                  locationController,
                  (value) {
                    if (value == null || value.isEmpty) {
                      return 'Location is required';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 15),
                SizedBox(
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
                    onPressed: is_checked
                        ? () {
                            if (formKey.currentState!.validate()) {
                              Get.to(() => CompleteDetailsPage(
                                    firstnameController:
                                        widget.firstnameController,
                                    lastnameController:
                                        widget.lastnameController,
                                    emailIdController: widget.emailIdController,
                                    mobileController: widget.mobileController,
                                    organizationNameController:
                                        organizationNameController.text,
                                    licenseNumberController:
                                        licenseController.text,
                                    // bankNameController: bankNameController.text,
                                    // accountNumberController:
                                    //     accountNumberController.text,
                                    // ifscCodeController: ifscController.text,
                                    bankNameController:
                                        "Dummy Bank", // Dummy bank name
                                    accountNumberController:
                                        "1234567890", // Dummy account number
                                    ifscCodeController:
                                        "DUMMY000123", // Dummy IFSC code
                                    taxNumberController:
                                        taxNumberController.text,
                                    organizationAddressController:
                                        organizationAddressController.text,
                                    locationController: locationController.text,
                                  ));
                            }
                          }
                        : () {
                            setState(() {
                              showError = true;
                            });
                          },
                    child: const Text(
                      'Next',
                      style: TextStyle(
                        fontSize: 15,
                        color: Appcolors.black,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                SizedBox(
                  width: double.infinity,
                  height: 40,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Appcolors.pureWhite,
                      foregroundColor: Appcolors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    onPressed: () {
                      Get.to(() => CompleteDetailsPage(
                            firstnameController: widget.firstnameController,
                            lastnameController: widget.lastnameController,
                            emailIdController: widget.emailIdController,
                            mobileController: widget.mobileController,
                            organizationNameController: "",
                            licenseNumberController: "",
                            bankNameController: "",
                            accountNumberController: "",
                            ifscCodeController: "",
                            taxNumberController: "",
                            organizationAddressController: "",
                            locationController: "",
                          ));
                    },
                    child: const Text(
                      'Skip',
                      style: TextStyle(
                        fontSize: 15,
                        color: Appcolors.black,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                SizedBox(
                  height: 50,
                  child: Center(
                    child: Image.asset(Assets.bricksNewLogo),
                  ),
                ),
                if (isMessageVisible)
                  AnimatedOpacity(
                    opacity: isMessageVisible ? 1.0 : 0.0,
                    duration: const Duration(seconds: 3),
                    child: Center(
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: Appcolors.red,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Text(
                          'Please tick the check box and enter details',
                          style: TextStyle(
                            color: Appcolors.pureWhite,
                            fontWeight: FontWeight.w900,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget buildInputField(
    String label,
    String hintText,
    TextEditingController controller,
    String? Function(String?)? validator,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            color: Appcolors.pureWhite,
            fontWeight: FontWeight.w400,
          ),
        ),
        // const SizedBox(height: 4),
        SizedBox(
          width: double.infinity,
          height: 38,
          child: TextFormField(
            controller: controller,
            enabled: is_checked,
            validator: validator,
            decoration: InputDecoration(
              contentPadding:
                  const EdgeInsets.symmetric(vertical: 16.0, horizontal: 10.0),
              border: const OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(10)),
                borderSide: BorderSide.none,
              ),
              filled: true,
              fillColor: is_checked ? Appcolors.pureWhite : Appcolors.pureWhite,
              hintText: hintText,
              hintStyle: const TextStyle(fontSize: 13),
              errorStyle: const TextStyle(height: 0.2),
            ),
          ),
        ),
        const SizedBox(height: 10),
      ],
    );
  }
}
