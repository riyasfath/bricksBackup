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
  TextEditingController orgNameController = TextEditingController();
  TextEditingController licenseNumberController = TextEditingController();
  TextEditingController bankNameController = TextEditingController();
  TextEditingController accountNumberController = TextEditingController();
  TextEditingController ifscCodeController = TextEditingController();
  TextEditingController taxNumberController = TextEditingController();
  TextEditingController orgAddressController = TextEditingController();
  TextEditingController orgLocationController = TextEditingController();

  @override
  void initState() {
    super.initState();
    orgNameController = TextEditingController();
    licenseNumberController = TextEditingController();
    bankNameController = TextEditingController();
    accountNumberController = TextEditingController();
    ifscCodeController = TextEditingController();
    taxNumberController = TextEditingController();
    orgAddressController = TextEditingController();
    orgLocationController = TextEditingController();
  }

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
        title: const Text(
          'Edit Organization Details',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Appcolors.black,
            fontSize: 17,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Appcolors.black),
          onPressed: () {
            Get.back(); // Navigate back
          },
        ),
      ),
      body: Padding(
          padding: const EdgeInsets.only(
            left: 16.0,
            right: 16.0,
            top: 16.0,
          ),
          child: Obx(() {
            if (profileController.isOrganizationLoading.isTrue) {
              return SizedBox(
                height: MediaQuery.of(context).size.height,
                width: MediaQuery.of(context).size.width,
                child: const Center(child: CircularProgressIndicator()),
              );
            } else {
              if (profileController.organizationList.isNotEmpty) {
                final orgList = profileController.organizationList[0];
                orgNameController.text = orgList.orgName;
                licenseNumberController.text = orgList.licenseNumber;
                bankNameController.text = orgList.bankName;
                accountNumberController.text = orgList.accountNumber;
                ifscCodeController.text = orgList.ifscCode;
                taxNumberController.text = orgList.taxNumber;
                orgAddressController.text = orgList.orgAddress;
                orgLocationController.text = orgList.orgLocation;
              }
            }
            return SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 10),
                  _buildLabel("Organization Name"),
                  _buildTextField(orgNameController, "Name"),
                  _buildLabel("License Number"),
                  _buildTextField(licenseNumberController, "License Number",
                      keyboardType: TextInputType.number),
                  // _buildLabel("Bank Name"),
                  // _buildTextField(bankNameController, "Bank Name"),
                  // _buildLabel("Account Number"),
                  // _buildTextField(
                  //   accountNumberController,
                  //   "Account Number",
                  //   keyboardType: TextInputType.number,
                  // ),
                  // _buildLabel("IFSC Code"),
                  //_buildTextField(ifscCodeController, "IFSC Number"),
                  _buildLabel("Tax Number"),
                  _buildTextField(taxNumberController, "Tax Number"),
                  _buildLabel("Organization Address"),
                  _buildTextField(orgAddressController, "Address", maxLines: 3),
                  _buildLabel("Organization Location"),
                  _buildTextField(orgLocationController, "Location"),
                  const SizedBox(height: 20),
                  _buildConfirmButton(profileController),
                  const SizedBox(height: 10),
                ],
              ),
            );
          })),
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
              : () async {
                  profileController.editOrganization(
                    orgNameController.text,
                    licenseNumberController.text,
                    // bankNameController.text,
                    // accountNumberController.text,
                    // ifscCodeController.text,
                    "Dummy Bank", // Dummy bank name
                    "1234567890", // Dummy account number
                    "DUMMY000123", // Dummy IFSC code
                    taxNumberController.text,
                    orgAddressController.text,
                    orgLocationController.text,
                  );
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




// appBar: AppBar(
//         automaticallyImplyLeading: false, // Removes the default back button
//         title: Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             const Text(
//               'Edit Profile',
//               style: TextStyle(
//                 fontWeight: FontWeight.bold,
//                 color: Appcolors.black,
//                 fontSize: 17,
//               ),
//             ),
//             InkWell(
//               onTap: () {
//                 profileController.fetchOrganization();
//                 Get.to(() => const EditOrganisation());
//               },
//               child: Align(
//                 alignment: Alignment.bottomRight,
//                 child: Container(
//                   height: 30,
//                   width: 180,
//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(8.0),
//                     border: Border.all(
//                       width: 1,
//                       color: Appcolors.grey,
//                       style: BorderStyle.solid,
//                     ),
//                   ),
//                   child: const Center(
//                     child: Text(
//                       "Edit & Add your organization",
//                       style: TextStyle(
//                         color: Appcolors.black,
//                         fontSize: 12,
//                         fontWeight: FontWeight.w500,
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back, color: Appcolors.black),
//           onPressed: () {
//             Get.back(); // Navigate back
//           },
//         ),
//       ),