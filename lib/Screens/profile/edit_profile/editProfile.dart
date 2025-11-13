import 'package:bricksnmix/Controller/dropdown_controller/countrystateController.dart';
import 'package:bricksnmix/Controller/profile_controller/ProfileController.dart';
import 'package:bricksnmix/Screens/profile/edit_profile/editOrganization.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController mobileController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final TextEditingController cityController = TextEditingController();
  final TextEditingController pincodeController = TextEditingController();
  final TextEditingController stateController = TextEditingController();
  final TextEditingController countryController = TextEditingController();

  final CountryStateController countryStateController =
      Get.put(CountryStateController());
  final ProfileController profileController = Get.put(ProfileController());

  @override
  void initState() {
    super.initState();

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

      countryStateController.selectedCountry.value = user.country;
      countryStateController.selectedState.value = user.state;
      countryStateController.fetchStates(user.country);
    }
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
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Edit Profile',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Appcolors.black,
            fontSize: 17,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Obx(() {
          if (profileController.isLoading.isTrue) {
            return const Center(child: CircularProgressIndicator());
          }

          return SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildLabel("First Name"),
                  _buildTextField(firstNameController, "First Name"),
                  _buildLabel("Last Name"),
                  _buildTextField(lastNameController, "Last Name"),
                  _buildLabel("Mobile Number"),
                  _buildTextField(mobileController, "Mobile Number",
                      keyboardType: TextInputType.phone),
                  _buildLabel("Address"),
                  _buildTextField(addressController, "Address", maxLines: 3),
                  _buildLabel("Country"),
                  Obx(() => _buildDropdownField(
                        "Select Country",
                        countryStateController.countryList
                            .map((c) => c.name)
                            .toSet()
                            .toList(),
                        countryController,
                        (String? newValue) {
                          if (newValue != null) {
                            countryStateController.selectCountry(newValue);
                            countryController.text = newValue;
                            stateController.text = "";
                            countryStateController.selectedState.value = "";
                            countryStateController.fetchStates(newValue);
                          }
                        },
                      )),
                  _buildLabel("State"),
                  Obx(() => _buildDropdownField(
                        "Select State",
                        countryStateController.stateList
                            .map((s) => s.name)
                            .toSet()
                            .toList(),
                        stateController,
                        (String? newValue) {
                          if (newValue != null) {
                            countryStateController.selectState(newValue);
                            stateController.text = newValue;
                          }
                        },
                      )),
                  _buildLabel("City"),
                  _buildTextField(cityController, "City"),
                  _buildLabel("Pincode"),
                  _buildTextField(pincodeController, "Pincode",
                      keyboardType: TextInputType.number),
                  const SizedBox(height: 20),
                  buildOrgButton(profileController),
                  const SizedBox(height: 10),
                  buildCancelButton(),
                  const SizedBox(height: 10),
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
        style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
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
          borderSide: const BorderSide(color: Appcolors.green, width: 2),
        ),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      ),
    );
  }

  Widget _buildDropdownField(String hint, List<String> items,
      TextEditingController controller, Function(String?)? onChanged) {
    return DropdownButtonFormField<String>(
      initialValue: controller.text.isEmpty ? null : controller.text,
      hint: Text(hint, style: const TextStyle(color: Colors.grey)),
      items: items
          .map((item) => DropdownMenuItem(
                value: item,
                child: Text(item, style: const TextStyle(color: Colors.black)),
              ))
          .toList(),
      onChanged: onChanged,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "Please select $hint";
        }
        return null;
      },
      decoration: InputDecoration(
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
          borderSide: const BorderSide(color: Appcolors.green, width: 2),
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
          onPressed: profileController.editLoading.isTrue
              ? null
              : () {
                  if (_formKey.currentState!.validate()) {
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
                  } else {
                    Get.snackbar("Error", "Please fill all required fields");
                  }
                },
          child: profileController.editLoading.isTrue
              ? const CircularProgressIndicator()
              : const Text(
                  "Confirm",
                  style: TextStyle(
                    fontSize: 16,
                    color: Appcolors.pureWhite,
                    fontWeight: FontWeight.bold,
                  ),
                ),
        ),
      );
    });
  }

  Widget buildCancelButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Appcolors.red,
          padding: const EdgeInsets.symmetric(vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        onPressed: () => Get.back(),
        child: const Text(
          "Cancel",
          style: TextStyle(
            fontSize: 16,
            color: Appcolors.pureWhite,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget buildOrgButton(ProfileController profileController) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Appcolors.yellowOrange,
          padding: const EdgeInsets.symmetric(vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        onPressed: () {
          profileController.fetchOrganization();
          Get.to(() => const EditOrganisation());
        },
        child: const Text(
          "Add & Edit Organization",
          style: TextStyle(
            fontSize: 16,
            color: Appcolors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
