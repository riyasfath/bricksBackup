import 'package:bricksnmix/Controller/ProfileController.dart';
import 'package:bricksnmix/Controller/auth_controllers/AccessController.dart';
import 'package:bricksnmix/Controller/auth_controllers/LoginController.dart';
import 'package:bricksnmix/Screens/auth/edit_profile/editOrganization.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  TextEditingController firstNameController = TextEditingController();
  TextEditingController lastNameController = TextEditingController();
  TextEditingController mobileController = TextEditingController();
  TextEditingController addressController = TextEditingController();
  TextEditingController cityController = TextEditingController();
  TextEditingController pincodeController = TextEditingController();
  TextEditingController stateController = TextEditingController();
  TextEditingController countryController = TextEditingController();

  @override
  void initState() {
    super.initState();
    firstNameController = TextEditingController();
    lastNameController = TextEditingController();
    mobileController = TextEditingController();
    addressController = TextEditingController();
    cityController = TextEditingController();
    pincodeController = TextEditingController();
    stateController = TextEditingController();
    countryController = TextEditingController();
    final ProfileController profileController = Get.put(ProfileController());

    profileController.onInit();
  }

  @override
  void dispose() {
    firstNameController.dispose();
    lastNameController.dispose();
    mobileController.dispose();
    addressController.dispose();
    cityController.dispose();
    pincodeController.dispose();
    stateController.dispose();
    countryController.dispose();
    final ProfileController profileController = Get.put(ProfileController());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ProfileController profileController = Get.find<ProfileController>();
    final LoginController loginController = Get.find<LoginController>();
    final AccessController accessController = Get.find<AccessController>();
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Edit Profile',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Appcolors.forestGreen,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.only(left: 16.0, right: 16.0, bottom: 16.0),
        child: Obx(() {
          if (profileController.isLoading.isTrue) {
            return SizedBox(
              height: MediaQuery.of(context).size.height,
              width: MediaQuery.of(context).size.width,
              child: const Center(child: CircularProgressIndicator()),
            );
          } else {
            if (profileController.userList.isNotEmpty) {
              final user = profileController.userList[0];
              firstNameController.text = user.firstName;
              lastNameController.text = user.lastName;
              mobileController.text = user.mobileNumber;
              addressController.text = user.address;
              cityController.text = user.city;
              pincodeController.text = user.postCode;
              stateController.text = user.state;
              countryController.text = user.country;
            }
          }
          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // const SizedBox(height: 30),
                // const Text(
                //   "Edit Profile",
                //   style: TextStyle(
                //       fontSize: 20,
                //       fontWeight: FontWeight.w600,
                //       color: Appcolors.forestGreen),
                // ),
                const SizedBox(height: 5),
                _buildLabel("First Name"),
                _buildTextField(firstNameController, "Name"),
                _buildLabel("Last Name"),
                _buildTextField(lastNameController, "Name"),
                _buildLabel("Mobile Number"),
                _buildTextField(mobileController, "Number",
                    keyboardType: TextInputType.phone),
                _buildLabel("Address"),
                _buildTextField(addressController, "Address", maxLines: 3),
                _buildLabel("Country"),
                _buildTextField(countryController, "Country"),
                _buildLabel("State"),
                _buildTextField(stateController, "State"),
                _buildLabel("City"),
                _buildTextField(cityController, "City"),
                _buildLabel("Pincode"),
                _buildTextField(pincodeController, "Pincode",
                    keyboardType: TextInputType.number),
                const SizedBox(height: 20),
                _buildConfirmButton(profileController),
                const SizedBox(height: 10),
                _buildAddOrganization(),
              ],
            ),
          );
        }),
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

  Widget _buildConfirmButton(ProfileController profileController) {
    return Obx(
      () {
        return SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Appcolors.forestGreen,
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10)),
            ),
            onPressed: profileController.editLoading.isTrue
                ? null
                : () async {
                    profileController.editProfile(
                      firstNameController.text,
                      lastNameController.text,
                      mobileController.text,
                      addressController.text,
                      countryController.text,
                      stateController.text,
                      cityController.text,
                      pincodeController.text,
                    );
                  },
            child: profileController.editLoading.isTrue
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
      },
    );
  }

  Widget _buildAddOrganization() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text("Edit & Add your organization",
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w400)),
        IconButton(
          icon: const Icon(Icons.add, color: Appcolors.forestGreen),
          onPressed: () {
            Get.to(
              () => const EditOrganisation(),
            );
          },
        ),
      ],
    );
  }
}
