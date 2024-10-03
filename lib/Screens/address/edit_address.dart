import 'package:bricksnmix/Controller/edit_address_contoller.dart';
import 'package:bricksnmix/Custom_Widget/AddressTextformfield.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class EditAddress extends StatefulWidget {
  final int addressId;

  const EditAddress({super.key, required this.addressId});

  @override
  State<EditAddress> createState() => _EditAddressState();
}

class _EditAddressState extends State<EditAddress> {
  TextEditingController? nameController;
  TextEditingController? phoneController;
  TextEditingController? houseNameController;
  TextEditingController? pincodeController;
  TextEditingController? placeController;
  TextEditingController? stateController;
  TextEditingController? landmarkController;
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    // editAddressController.getAddressById(widget.addressId);
    nameController = TextEditingController();
    phoneController = TextEditingController();
    houseNameController = TextEditingController();
    pincodeController = TextEditingController();
    placeController = TextEditingController();
    stateController = TextEditingController();
    landmarkController = TextEditingController();
  }

  @override
  void dispose() {
    nameController?.dispose();
    phoneController?.dispose();
    houseNameController?.dispose();
    pincodeController?.dispose();
    placeController?.dispose();
    stateController?.dispose();
    landmarkController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var screenSize = MediaQuery.of(context).size;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Edit Delivery Address',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Get.back();
          },
        ),
      ),
      body: GetBuilder(
        init: EditAddressController(),
        builder: (controller) {
          
          if (controller.getAddressLoading.isTrue) {
            return const Center(child: CircularProgressIndicator());
          } else if (controller.addressList.isEmpty) {
            return const Center(child: Text('No address found.'));
          } else {
            final address = controller.addressList[0];
            nameController?.text = address.name;
            phoneController?.text = address.mobile;
            houseNameController?.text = address.houseName;
            pincodeController?.text = address.pincode.toString();
            placeController?.text = address.city;
            stateController?.text = address.state;
            landmarkController?.text = address.landmark;
            return Padding(
              padding: const EdgeInsets.all(8.0),
              child: SingleChildScrollView(
                child: Form(
                  key: formKey,
                  child: Column(
                    children: [
                      AddressTextFormField(
                        controller: nameController!,
                        hintText: 'Full Name (Required) *',
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Full Name is required';
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: screenSize.height * 0.020),
                      AddressTextFormField(
                        controller: phoneController!,
                        hintText: 'Phone Number (Required) *',
                        keyboardType: TextInputType.phone,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly
                        ],
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Phone Number is required';
                          }
                          String trimmedValue = value.trim();
                          if (trimmedValue.length < 7 ||
                              trimmedValue.length > 15) {
                            return 'Phone Number must be between 7 and 15 digits';
                          }
                          String pattern = r'^\+?[1-9]\d{1,14}$';
                          RegExp regExp = RegExp(pattern);
                          if (!regExp.hasMatch(trimmedValue)) {
                            return 'Enter a valid phone number';
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: screenSize.height * 0.020),
                      AddressTextFormField(
                        controller: houseNameController!,
                        hintText: 'House No., Building Name (Required) *',
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'House Number is required';
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: screenSize.height * 0.020),
                      Row(
                        children: [
                          Expanded(
                            child: AddressTextFormField(
                              controller: pincodeController!,
                              hintText: 'Pincode (Required) *',
                              keyboardType: TextInputType.number,
                              inputFormatters: [
                                FilteringTextInputFormatter.digitsOnly
                              ],
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Pincode is required';
                                }
                                return null;
                              },
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: AddressTextFormField(
                              controller: placeController!,
                              hintText: 'Place/City (Required) *',
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Place is required';
                                }
                                return null;
                              },
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: screenSize.height * 0.020),
                      AddressTextFormField(
                        controller: stateController!,
                        hintText: 'State (Required) *',
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'State is required';
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: screenSize.height * 0.020),
                      AddressTextFormField(
                        controller: landmarkController!,
                        hintText: 'Landmark (Required) *',
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Landmark is required';
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: screenSize.height * 0.025),
                      SizedBox(
                        width: double.infinity,
                        child: Obx(
                          () => ElevatedButton(
                            onPressed: controller.isLoading.isTrue
                                ? null
                                : () async {
                                    if (formKey.currentState!.validate()) {
                                      await controller.updateAddress(
                                        addressId: widget.addressId,
                                        name: nameController!.text,
                                        mobileNumber:
                                            phoneController?.text ?? '',
                                        houseName:
                                            houseNameController?.text ?? '',
                                        pincode: int.parse(
                                            pincodeController?.text ?? ''),
                                        city: placeController?.text ?? '',
                                        landmark:
                                            landmarkController?.text ?? '',
                                        state: stateController?.text ?? '',
                                      );
                                    }
                                  },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Appcolors.forestGreen,
                              foregroundColor: Appcolors.white,
                              elevation: 5,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 30,
                                vertical: 15,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20),
                              ),
                            ),
                            child: controller.isLoading.isTrue
                                ? const CircularProgressIndicator()
                                : const Text(
                                    'Update Address',
                                    style: TextStyle(
                                      fontSize: 20,
                                      color: Appcolors.pureWhite,
                                      fontWeight: FontWeight.bold,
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
        },
      ),
    );
  }
}
