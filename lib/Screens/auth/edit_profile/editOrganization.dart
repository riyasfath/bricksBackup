import 'package:bricksnmix/Controller/OrganisationController.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class EditOrganisation extends StatefulWidget {
  const EditOrganisation({super.key});

  @override
  State<EditOrganisation> createState() => _EditOrganisationState();
}

class _EditOrganisationState extends State<EditOrganisation> {
  final OrganizationController organizationController =
      Get.put(OrganizationController());

  final TextEditingController organNameController = TextEditingController();
  final TextEditingController licenseNumberController = TextEditingController();
  final TextEditingController bankNumberController = TextEditingController();
  final TextEditingController accountNumberController = TextEditingController();
  final TextEditingController ifscNumberController = TextEditingController();
  final TextEditingController taxNumberController = TextEditingController();
  final TextEditingController organAddressController = TextEditingController();
  final TextEditingController organLocationController = TextEditingController();

  @override
  void initState() {
    super.initState();
    loadOrganizationDetails();
  }

  void loadOrganizationDetails() {
    if (organizationController.organizationList.isNotEmpty) {
      var org = organizationController.organizationList.first;
      organNameController.text = org.name;
      licenseNumberController.text = org.licenseNumber;
      bankNumberController.text = org.bankName;
      accountNumberController.text = org.accountNumber;
      ifscNumberController.text = org.ifsc;
      taxNumberController.text = org.taxNumber;
      organAddressController.text = org.address;
      organLocationController.text = org.location;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 30),
              const Text(
                "Edit Organization Details",
                style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w600,
                    color: Appcolors.forestGreen),
              ),
              const SizedBox(height: 10),
              _buildLabel("Organization Name"),
              _buildTextField(organNameController, "Name"),
              _buildLabel("License Number"),
              _buildTextField(licenseNumberController, "License Number",
                  keyboardType: TextInputType.number),
              _buildLabel("Bank Name"),
              _buildTextField(bankNumberController, "Bank Name"),
              _buildLabel("Account Number"),
              _buildTextField(accountNumberController, "Account Number",
                  keyboardType: TextInputType.number),
              _buildLabel("IFSC Code"),
              _buildTextField(ifscNumberController, "IFSC Number"),
              _buildLabel("Tax Number"),
              _buildTextField(taxNumberController, "Tax Number"),
              _buildLabel("Organization Address"),
              _buildTextField(organAddressController, "Address", maxLines: 3),
              _buildLabel("Organization Location"),
              _buildTextField(organLocationController, "Location"),
              const SizedBox(height: 20),
              _buildConfirmButton(),
              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLabel(String text, {bool isHeader = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5.0),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: isHeader ? Colors.green : Colors.black,
        ),
      ),
    );
  }

  Widget _buildTextField(TextEditingController controller, String hint,
      {TextInputType keyboardType = TextInputType.text, int maxLines = 1}) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      maxLines: maxLines,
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

  Widget _buildConfirmButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Appcolors.forestGreen,
          padding: const EdgeInsets.symmetric(vertical: 14),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
        onPressed: () async {
          await organizationController.updateOrganization(
            organNameController.text,
            licenseNumberController.text,
            bankNumberController.text,
            accountNumberController.text,
            ifscNumberController.text,
            taxNumberController.text,
            organAddressController.text,
            organLocationController.text,
          );
        },
        child: const Text("Confirm",
            style: TextStyle(
                fontSize: 16,
                color: Appcolors.pureWhite,
                fontWeight: FontWeight.w500)),
      ),
    );
  }
}
