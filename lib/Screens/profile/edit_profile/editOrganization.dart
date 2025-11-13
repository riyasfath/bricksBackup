import 'package:bricksnmix/Controller/profile_controller/ProfileController.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class EditOrganisation extends StatefulWidget {
  const EditOrganisation({super.key});

  @override
  State<EditOrganisation> createState() => _EditOrganisationState();
}

class _EditOrganisationState extends State<EditOrganisation> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController orgNameController = TextEditingController();
  final TextEditingController licenseNumberController = TextEditingController();
  final TextEditingController bankNameController = TextEditingController();
  final TextEditingController accountNumberController = TextEditingController();
  final TextEditingController ifscCodeController = TextEditingController();
  final TextEditingController taxNumberController = TextEditingController();
  final TextEditingController orgAddressController = TextEditingController();
  final TextEditingController orgLocationController = TextEditingController();

  @override
  void dispose() {
    orgNameController.dispose();
    licenseNumberController.dispose();
    bankNameController.dispose();
    accountNumberController.dispose();
    ifscCodeController.dispose();
    taxNumberController.dispose();
    orgAddressController.dispose();
    orgLocationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ProfileController profileController = Get.find<ProfileController>();

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Obx(() {
          return Text(
            profileController.isOrganizationAvailable.isTrue
                ? 'Edit Organization Details'
                : 'Add Organization Details',
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: Appcolors.black,
              fontSize: 17,
            ),
          );
        }),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Appcolors.black),
          onPressed: () => Get.back(),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Obx(() {
          if (profileController.isOrganizationLoading.isTrue) {
            return const Center(child: CircularProgressIndicator());
          }

          // Load existing organization data if available
          if (profileController.organizationList.isNotEmpty) {
            final org = profileController.organizationList[0];
            orgNameController.text = org.orgName;
            licenseNumberController.text = org.licenseNumber;
            bankNameController.text = org.bankName;
            accountNumberController.text = org.accountNumber;
            ifscCodeController.text = org.ifscCode;
            taxNumberController.text = org.taxNumber;
            orgAddressController.text = org.orgAddress;
            orgLocationController.text = org.orgLocation;
          }

          return SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildLabel("Organization Name"),
                  _buildTextField(orgNameController, "Name"),
                  _buildLabel("License Number"),
                  _buildTextField(licenseNumberController, "License Number",
                      keyboardType: TextInputType.number),
                  _buildLabel("Bank Name"),
                  _buildTextField(bankNameController, "Bank Name"),
                  _buildLabel("Account Number"),
                  _buildTextField(accountNumberController, "Account Number",
                      keyboardType: TextInputType.number),
                  _buildLabel("IFSC Code"),
                  _buildTextField(ifscCodeController, "IFSC Code"),
                  _buildLabel("Tax Number"),
                  _buildTextField(taxNumberController, "Tax Number"),
                  _buildLabel("Organization Address"),
                  _buildTextField(orgAddressController, "Address", maxLines: 3),
                  _buildLabel("Organization Location"),
                  _buildTextField(orgLocationController, "Location"),
                  const SizedBox(height: 20),
                  _buildConfirmButton(profileController),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5.0),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: Colors.black,
        ),
      ),
    );
  }

  Widget _buildTextField(TextEditingController controller, String hint,
      {TextInputType keyboardType = TextInputType.text, int maxLines = 1}) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      maxLines: maxLines,
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return "This field is required";
        }
        return null;
      },
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Appcolors.textGrey),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Appcolors.grey, width: 1.5),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Appcolors.grey),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide:
              const BorderSide(color: Appcolors.forestGreen, width: 1.5),
        ),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      ),
    );
  }

  Widget _buildConfirmButton(ProfileController profileController) {
    return Obx(() {
      return SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Appcolors.forestGreen,
            padding: const EdgeInsets.symmetric(vertical: 14),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          ),
          onPressed: profileController.editOrganizationLoading.isTrue
              ? null
              : () {
                  if (_formKey.currentState!.validate()) {
                    profileController.editOrganization(
                      orgNameController.text,
                      licenseNumberController.text,
                      bankNameController.text,
                      accountNumberController.text,
                      ifscCodeController.text,
                      taxNumberController.text,
                      orgAddressController.text,
                      orgLocationController.text,
                      profileController.isOrganizationAvailable.value,
                    );
                  } else {
                    Get.snackbar("Error", "Please fill all required fields");
                  }
                },
          child: profileController.editOrganizationLoading.isTrue
              ? const CircularProgressIndicator()
              : const Text(
                  "Confirm",
                  style: TextStyle(
                    fontSize: 16,
                    color: Appcolors.pureWhite,
                    fontWeight: FontWeight.w500,
                  ),
                ),
        ),
      );
    });
  }
}
