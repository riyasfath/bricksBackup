import 'package:bricksnmix/Controller/profile_controller/ProfileController.dart';
import 'package:bricksnmix/Controller/auth_controllers/AccessController.dart';
import 'package:bricksnmix/Controller/auth_controllers/LoginController.dart';
import 'package:bricksnmix/Screens/auth/user_auth/login.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class EditProfile extends StatefulWidget {
  const EditProfile({super.key});

  @override
  State<EditProfile> createState() => _EditProfileState();
}

class _EditProfileState extends State<EditProfile> {
  TextEditingController? phoneController;
  TextEditingController? addressController;
  TextEditingController? cityController;
  TextEditingController? pincodeController;
  TextEditingController? stateController;
  TextEditingController? countryController;

  @override
  void initState() {
    super.initState();
    phoneController = TextEditingController();
    addressController = TextEditingController();
    cityController = TextEditingController();
    pincodeController = TextEditingController();
    stateController = TextEditingController();
    countryController = TextEditingController();
    final ProfileController profileController = Get.put(ProfileController());
    // final LoginController loginController = Get.put(LoginController());

    profileController.onInit();
  }

  @override
  void dispose() {
    phoneController?.dispose();
    addressController?.dispose();
    cityController?.dispose();
    pincodeController?.dispose();
    stateController?.dispose();
    countryController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ProfileController profileController = Get.find<ProfileController>();
    final LoginController loginController = Get.find<LoginController>();
    final AccessController accessController = Get.find<AccessController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Edit Profile"),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            FocusScope.of(context).unfocus();

            Future.delayed(const Duration(milliseconds: 300), () {
              Get.back();
            });
          },
        ),
      ),
      resizeToAvoidBottomInset: true,
      body: LayoutBuilder(builder: (context, constraints) {
        return SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: constraints.maxHeight, // Set minimum height
            ),
            child: Padding(
              padding: const EdgeInsets.all(15.0),
              child: IntrinsicHeight(
                child: Obx(
                  () {
                    if (profileController.isLoading.isTrue) {
                      return SizedBox(
                        height: MediaQuery.of(context).size.height,
                        width: MediaQuery.of(context).size.width,
                        child: const Center(
                          child: CircularProgressIndicator(),
                        ),
                      );
                    } else if (accessController.checkingIsLoggedIn.value) {
                      if (profileController.userList.isNotEmpty) {
                        final user = profileController.userList[0];

                        phoneController?.text = user.mobileNumber;
                        addressController?.text = user.address;
                        cityController?.text = user.city;
                        pincodeController?.text = user.postCode;
                        stateController?.text = user.state;
                        countryController?.text = user.country;

                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              "Complete Your Profile",
                              style: TextStyle(
                                color: Appcolors.black,
                                fontSize: 24,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 10),
                            const Text(
                              "Let's know you better. This will help us connect you with the right customers.",
                              style: TextStyle(fontSize: 14),
                            ),
                            const SizedBox(height: 10),
                            const Text(
                              "Phone Number",
                              style: TextStyle(
                                color: Appcolors.textGrey,
                                fontSize: 16,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(15),
                                color: Appcolors.textfieldColor,
                              ),
                              child: TextFormField(
                                controller: phoneController,
                                keyboardType: TextInputType.phone,
                                inputFormatters: [
                                  FilteringTextInputFormatter.digitsOnly,
                                ],
                                decoration: const InputDecoration(
                                  border: InputBorder.none,
                                  hintText: 'Phone Number',
                                  hintStyle: TextStyle(fontSize: 13),
                                  contentPadding:
                                      EdgeInsets.symmetric(horizontal: 10),
                                ),
                              ),
                            ),
                            const SizedBox(height: 5),
                            const Text(
                              "Address",
                              style: TextStyle(
                                color: Appcolors.textGrey,
                                fontSize: 16,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Container(
                              height: 150,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(15),
                                color: Appcolors.textfieldColor,
                              ),
                              child: TextFormField(
                                controller: addressController,
                                decoration: const InputDecoration(
                                  border: InputBorder.none,
                                  hintText: 'Address',
                                  hintStyle: TextStyle(fontSize: 13),
                                  contentPadding:
                                      EdgeInsets.symmetric(horizontal: 10),
                                ),
                              ),
                            ),
                            const SizedBox(height: 5),
                            const Text(
                              "Pincode",
                              style: TextStyle(
                                color: Appcolors.textGrey,
                                fontSize: 16,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(15),
                                color: Appcolors.textfieldColor,
                              ),
                              child: TextFormField(
                                controller: pincodeController,
                                keyboardType: TextInputType.phone,
                                inputFormatters: [
                                  FilteringTextInputFormatter.digitsOnly,
                                ],
                                decoration: const InputDecoration(
                                  border: InputBorder.none,
                                  hintText: 'Pincode',
                                  hintStyle: TextStyle(fontSize: 13),
                                  contentPadding:
                                      EdgeInsets.symmetric(horizontal: 10),
                                ),
                              ),
                            ),
                            const SizedBox(height: 5),
                            const Text(
                              "City",
                              style: TextStyle(
                                color: Appcolors.textGrey,
                                fontSize: 16,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(15),
                                color: Appcolors.textfieldColor,
                              ),
                              child: TextFormField(
                                controller: cityController,
                                decoration: const InputDecoration(
                                  border: InputBorder.none,
                                  hintText: 'City',
                                  hintStyle: TextStyle(fontSize: 13),
                                  contentPadding:
                                      EdgeInsets.symmetric(horizontal: 10),
                                ),
                              ),
                            ),
                            const SizedBox(height: 5),
                            const Text(
                              "State",
                              style: TextStyle(
                                color: Appcolors.textGrey,
                                fontSize: 16,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(15),
                                color: Appcolors.textfieldColor,
                              ),
                              child: TextFormField(
                                controller: stateController,
                                decoration: const InputDecoration(
                                  border: InputBorder.none,
                                  hintText: 'State',
                                  hintStyle: TextStyle(fontSize: 13),
                                  contentPadding:
                                      EdgeInsets.symmetric(horizontal: 10),
                                ),
                              ),
                            ),
                            const SizedBox(height: 5),
                            const Text(
                              "Country",
                              style: TextStyle(
                                color: Appcolors.textGrey,
                                fontSize: 16,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(15),
                                color: Appcolors.textfieldColor,
                              ),
                              child: TextFormField(
                                controller: countryController,
                                decoration: const InputDecoration(
                                  border: InputBorder.none,
                                  hintText: 'Country',
                                  hintStyle: TextStyle(fontSize: 13),
                                  contentPadding:
                                      EdgeInsets.symmetric(horizontal: 10),
                                ),
                              ),
                            ),
                            const SizedBox(height: 25),
                            SizedBox(
                              width: double.infinity,
                              child: ElevatedButton(
                                onPressed: () {
                                  // FocusScope.of(context).unfocus();
                                  // profileController.editProfile(
                                  //   phoneController?.text ?? '',
                                  //   addressController?.text ?? '',
                                  //   pincodeController?.text ?? '',
                                  //   cityController?.text ?? '',                  // old edit profile
                                  //   stateController?.text ?? '',
                                  //   countryController?.text ?? '',
                                  // );
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Appcolors.forestGreen,
                                  foregroundColor: Appcolors.white,
                                  elevation: 5,
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 30, vertical: 15),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                ),
                                child: profileController.editLoading.isTrue
                                    ? const CircularProgressIndicator()
                                    : const Text(
                                        'Update',
                                        style: TextStyle(
                                          fontSize: 20,
                                          color: Appcolors.pureWhite,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                              ),
                            ),
                          ],
                        );
                      } else {
                        return Center(
                          child: Text.rich(
                            TextSpan(
                              children: [
                                WidgetSpan(
                                  child: InkWell(
                                    onTap: () {
                                      Get.to(() => const Login());
                                    },
                                    child: const Text(
                                      'Click here.. ',
                                      style: TextStyle(
                                        color: Appcolors.navyBlue,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ),
                                const TextSpan(
                                  text: 'to Login!',
                                  style: TextStyle(
                                    color: Appcolors.black,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }
                    } else {
                      return Center(
                        child: Text.rich(
                          TextSpan(
                            children: [
                              WidgetSpan(
                                child: InkWell(
                                  onTap: () {
                                    Get.to(() => const Login());
                                  },
                                  child: const Text(
                                    'Click here.. ',
                                    style: TextStyle(
                                      color: Appcolors.navyBlue,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                              const TextSpan(
                                text: 'to Login!',
                                style: TextStyle(
                                  color: Appcolors.black,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }
                  },
                ),
              ),
            ),
          ),
        );
      }),
    );
  }
}
