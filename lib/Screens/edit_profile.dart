import 'package:bricksnmix/Controller/ProfileController.dart';
import 'package:bricksnmix/Widgets/Base_App_Bar.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class EditProfile extends StatefulWidget {
  const EditProfile({super.key});

  @override
  State<EditProfile> createState() => _EditProfileState();
}

class _EditProfileState extends State<EditProfile> {
  TextEditingController? nameController;
  TextEditingController? aboutController;
  TextEditingController? phoneController;
  TextEditingController? locationController;

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController();
    aboutController = TextEditingController();
    phoneController = TextEditingController();
    locationController = TextEditingController();
    final ProfileController profileController = Get.put(ProfileController());
    profileController.onInit();
  }

  @override
  void dispose() {
    nameController?.dispose();
    aboutController?.dispose();
    phoneController?.dispose();
    locationController?.dispose();
    super.dispose();
  }

    @override
  Widget build(BuildContext context) {
    final ProfileController profileController = Get.find<ProfileController>();

    return Scaffold(
      appBar: BaseAppBar(
        appBar: AppBar(),
        title: const Text("Edit Profile"),
        centerResult: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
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
            } else if (profileController.userList.isNotEmpty) {
              final user = profileController.userList[0];

              // Update controllers with data
              nameController?.text = user.slug;
              aboutController?.text = user.mobile;
              phoneController?.text = user.phone;
              locationController?.text = user.address;

              return SingleChildScrollView(
                child: Column(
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
                      "Business Name",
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
                        controller: nameController,
                        decoration: const InputDecoration(
                          border: InputBorder.none,
                          hintText: 'Business name',
                          hintStyle: TextStyle(fontSize: 13),
                          contentPadding: EdgeInsets.symmetric(horizontal: 10),
                        ),
                      ),
                    ),
                    const SizedBox(height: 5),
                    const Text(
                      "About Your Business",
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
                        controller: aboutController,
                        decoration: const InputDecoration(
                          border: InputBorder.none,
                          hintText: 'Tell Customers About Your Business',
                          hintStyle: TextStyle(fontSize: 13),
                          contentPadding: EdgeInsets.symmetric(horizontal: 10),
                        ),
                      ),
                    ),
                    const SizedBox(height: 5),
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
                        decoration: const InputDecoration(
                          border: InputBorder.none,
                          hintText: 'Phone Number',
                          hintStyle: TextStyle(fontSize: 13),
                          contentPadding: EdgeInsets.symmetric(horizontal: 10),
                        ),
                      ),
                    ),
                    const SizedBox(height: 5),
                    const Text(
                      "Location",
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
                        controller: locationController,
                        decoration: const InputDecoration(
                          border: InputBorder.none,
                          hintText: 'Location',
                          hintStyle: TextStyle(fontSize: 13),
                          contentPadding: EdgeInsets.symmetric(horizontal: 10),
                        ),
                      ),
                    ),
                    const SizedBox(height: 25),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Appcolors.forestGreen,
                          elevation: 5,
                          padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                        child: const Text(
                          'Update',
                          style: TextStyle(
                            fontSize: 18,
                            color: Appcolors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            } else {
              return Center(child: Text("No user data available"));
            }
          },
        ),
      ),
    );
  }

}
