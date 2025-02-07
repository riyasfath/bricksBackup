import 'dart:async';
import 'package:bricksnmix/Screens/auth/user_auth/Complete_detailspage.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OrganizationDetails extends StatefulWidget {
  const OrganizationDetails({super.key});
  @override
  State<OrganizationDetails> createState() => _OrganizationDetailsState();
}

class _OrganizationDetailsState extends State<OrganizationDetails> {
  bool is_checked = false;
  bool showError = false;
  bool isMessageVisible = false;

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
              buildInputField("Organization Name", "Name"),
              const SizedBox(height: 5),
              buildInputField("License Number", "License Number"),
              const SizedBox(height: 5),
              buildInputField("Bank Name", "Bank Name"),
              const SizedBox(height: 5),
              buildInputField("Account Number", "Account Number"),
              const SizedBox(height: 5),
              buildInputField("IFSC Code", "IFSC Code"),
              const SizedBox(height: 5),
              buildInputField("Tax Number", "Tax"),
              const SizedBox(height: 5),
              buildInputField("Organization Address", "Address"),
              const SizedBox(height: 5),
              buildInputField("Location", "Location"),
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
                          Get.to(() => const CompleteDetailsPage());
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
                    Get.to(() => const CompleteDetailsPage());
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
    );
  }

  Widget buildInputField(String label, String hintText) {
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
            enabled: is_checked,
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
