import 'package:bricksnmix/generated/appColors.dart';
import 'package:flutter/material.dart';

class EditOrganisation extends StatefulWidget {
  const EditOrganisation({super.key});

  @override
  State<EditOrganisation> createState() => _EditOrganisationState();
}

class _EditOrganisationState extends State<EditOrganisation> {
  final TextEditingController organizationNameController =
      TextEditingController();
  final TextEditingController taxnumberController = TextEditingController();
  final TextEditingController mobileController = TextEditingController();
  final TextEditingController licenssenumberController =
      TextEditingController();
  final TextEditingController organisationaddressController =
      TextEditingController();
  final TextEditingController organizationlocationController =
      TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 100),
              const Text(
                "Edit Organization Details",
                style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w600,
                    color: Appcolors.forestGreen),
              ),
              const SizedBox(height: 60),
              _buildLabel("Organization Name"),
              _buildTextField(organizationNameController, "Name"),
              _buildLabel("Tax Number"),
              _buildTextField(taxnumberController, "Number",
                  keyboardType: TextInputType.number),
              _buildLabel("License Number"),
              _buildTextField(licenssenumberController, "Number",
                  keyboardType: TextInputType.number),
              _buildLabel("Organization Address"),
              _buildTextField(organisationaddressController, "Address",
                  maxLines: 3),
              _buildLabel("Organization Location"),
              _buildTextField(organizationlocationController, "Location"),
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

  Widget _buildDropdown(List<String> items, Function(String?) onChanged) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade400),
        borderRadius: BorderRadius.circular(10),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          isExpanded: true,
          hint: const Text("Select"),
          value: items.isNotEmpty ? items.first : null,
          items: items.map((String value) {
            return DropdownMenuItem<String>(
              value: value,
              child: Text(value),
            );
          }).toList(),
          onChanged: onChanged,
        ),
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
        onPressed: () {},
        child: const Text("Confirm",
            style: TextStyle(
                fontSize: 16,
                color: Appcolors.pureWhite,
                fontWeight: FontWeight.w500)),
      ),
    );
  }
}
