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
  TextEditingController firstNameController = TextEditingController();
  TextEditingController lastNameController = TextEditingController();
  TextEditingController mobileController = TextEditingController();
  TextEditingController addressController = TextEditingController();
  TextEditingController cityController = TextEditingController();
  TextEditingController pincodeController = TextEditingController();
  TextEditingController stateController = TextEditingController();
  TextEditingController countryController = TextEditingController();

  final CountryStateController countryStateController =
      Get.put(CountryStateController());
  final ProfileController profileController = Get.put(ProfileController());

  // @override
  // void initState() {
  //   super.initState();
  //   final ProfileController profileController = Get.put(ProfileController());
  //   profileController.onInit();

  //   if (profileController.userList.isNotEmpty) {
  //     final user = profileController.userList[0];

  //     firstNameController.text = user.firstName;
  //     lastNameController.text = user.lastName;
  //     mobileController.text = user.mobileNumber;
  //     addressController.text = user.address;
  //     cityController.text = user.city;
  //     pincodeController.text = user.postCode;
  //     stateController.text = user.state;
  //     countryController.text = user.country;
  //     countryStateController.selectedCountry.value = user.country;
  //     countryStateController.selectedState.value = user.state;
  //     countryStateController.fetchStates(user.country);
  //   }
  // }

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
    final ProfileController profileController = Get.find<ProfileController>();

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
        padding: const EdgeInsets.only(left: 16.0, right: 16.0, bottom: 16.0),
        child: Obx(() {
          if (profileController.isLoading.isTrue) {
            return const Center(child: CircularProgressIndicator());
          }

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

          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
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

                // Country Dropdown
                Obx(() => _buildTextField(
                      null,
                      "Select Country",
                      dropdownItems: countryStateController.countryList
                          .map((c) => c.name)
                          .toSet()
                          .toList(), // ✅ Removes duplicates
                      selectedValue: countryStateController.countryList
                              .map((c) => c.name)
                              .contains(countryController.text)
                          ? countryController.text
                          : null, // ✅ Ensures selected value exists
                      onChanged: (String? newValue) {
                        if (newValue != null) {
                          countryStateController.selectCountry(newValue);
                          countryController.text = newValue;
                          stateController.text = "";
                          countryStateController.selectedState.value = "";
                          countryStateController.fetchStates(newValue);
                        }
                      },
                    )),

// State Dropdown
                _buildLabel("State"),
                Obx(() => _buildTextField(
                      null,
                      "Select State",
                      dropdownItems: countryStateController.stateList
                          .map((s) => s.name)
                          .toSet()
                          .toList(), // ✅ Removes duplicates
                      selectedValue: countryStateController.stateList
                              .map((s) => s.name)
                              .contains(stateController.text)
                          ? stateController.text
                          : null, // ✅ Ensures selected value exists
                      onChanged: (String? newValue) {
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
                buildCancelButton(profileController),
                const SizedBox(height: 10),
                _buildConfirmButton(profileController),
              ],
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

  Widget _buildTextField(
    TextEditingController? controller,
    String hint, {
    TextInputType keyboardType = TextInputType.text,
    int maxLines = 1,
    List<String>? dropdownItems,
    String? selectedValue,
    Function(String?)? onChanged,
  }) {
    return dropdownItems == null
        ? TextField(
            controller: controller,
            keyboardType: keyboardType,
            maxLines: maxLines,
            style: const TextStyle(color: Appcolors.black),
            cursorColor: Appcolors.black,
            decoration: InputDecoration(
              hintText: hint,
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
          )
        : DropdownButtonFormField<String>(
            value: selectedValue?.isEmpty ?? true ? null : selectedValue,
            hint: Text(hint, style: const TextStyle(color: Colors.grey)),
            items: dropdownItems.map((item) {
              return DropdownMenuItem<String>(
                value: item,
                child: Text(
                  item,
                  style: const TextStyle(color: Colors.black, fontSize: 14),
                ),
              );
            }).toList(),
            onChanged: onChanged,
            decoration: InputDecoration(
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: const BorderSide(
                    color: Colors.green, width: 1.5), // ✅ Green border
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: const BorderSide(
                    color: Appcolors.grey), // ✅ Grey when not selected
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: const BorderSide(
                    color: Colors.green, width: 2), // ✅ Green when selected
              ),
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            ),
            dropdownColor: Colors.white, // ✅ Dropdown background color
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
                      fontWeight: FontWeight.bold,
                    ),
                  ),
          ),
        );
      },
    );
  }

  Widget buildCancelButton(ProfileController profileController) {
    return Obx(
      () {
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
            onPressed: () {
              Get.back();
            },
            child: profileController.isOrganizationLoading.isTrue
                ? const CircularProgressIndicator()
                : const Text(
                    "Cancel",
                    style: TextStyle(
                      fontSize: 16,
                      color: Appcolors.pureWhite,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
          ),
        );
      },
    );
  }

  Widget buildOrgButton(ProfileController profileController) {
    return Obx(
      () {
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
            onPressed: profileController.isOrganizationLoading.isTrue
                ? null
                : () async {
                    profileController.fetchOrganization();
                    Get.to(() => const EditOrganisation());
                  },
            child: profileController.isOrganizationLoading.isTrue
                ? const CircularProgressIndicator()
                : const Text(
                    "Add & Edit Organization",
                    style: TextStyle(
                      fontSize: 16,
                      color: Appcolors.black,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
          ),
        );
      },
    );
  }
}
