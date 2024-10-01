import 'package:bricksnmix/Controller/AddressController.dart';
import 'package:bricksnmix/Custom_Widget/AddressTextformfield.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class AddAddress extends StatefulWidget {
  const AddAddress({super.key});

  @override
  State<AddAddress> createState() => _AddAddressState();
}

class _AddAddressState extends State<AddAddress> {
  TextEditingController? nameController;
  TextEditingController? phoneController;
  TextEditingController? houseNameController;
  TextEditingController? pincodeController;
  TextEditingController? placeController;
  TextEditingController? stateController;
  TextEditingController? countryController;
  TextEditingController? landmarkController;
  final GlobalKey<FormState> anFormKey = GlobalKey<FormState>();

  @override
  void initState() {
    nameController = TextEditingController();
    phoneController = TextEditingController();
    houseNameController = TextEditingController();
    pincodeController = TextEditingController();
    placeController = TextEditingController();
    stateController = TextEditingController();
    countryController = TextEditingController();
    landmarkController = TextEditingController();
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
    nameController?.dispose();
    phoneController?.dispose();
    houseNameController?.dispose();
    pincodeController?.dispose();
    placeController?.dispose();
    stateController?.dispose();
    countryController?.dispose();
    landmarkController?.dispose();
  }

  @override
  Widget build(BuildContext context) {
    Addresscontroller addresscontroller = Get.put(Addresscontroller());
    var screenSize = MediaQuery.of(context).size;
    var width = screenSize.width;
    var height = screenSize.height;
    final anFormKey = GlobalKey<FormState>();
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Add Delivery Address',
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
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: SingleChildScrollView(
          child: Form(
            key: anFormKey,
            child: Column(
              children: [
                AddressTextFormField(
                  controller: nameController!,
                  hintText: 'Full Name(Required) *',
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Full Name is required';
                    }
                    return null;
                  },
                ),
                SizedBox(
                  height: height * 0.020,
                ),
                AddressTextFormField(
                  controller: phoneController!,
                  hintText: 'Phone Number (Required) *',
                  keyboardType: TextInputType.phone,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Phone Number is required';
                    }

                    String trimmedValue = value.trim();

                    if (trimmedValue.length < 7 || trimmedValue.length > 15) {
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
                SizedBox(
                  height: height * 0.020,
                ),
                AddressTextFormField(
                  controller: houseNameController!,
                  hintText: 'House No., Building Name(Required) *',
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'House Number is required';
                    }
                    return null;
                  },
                ),
                SizedBox(
                  height: height * 0.020,
                ),
                Row(
                  children: [
                    Expanded(
                      child: AddressTextFormField(
                        controller: pincodeController!,
                        hintText: 'Pincode(Required) *',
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
                    const SizedBox(
                      width: 10,
                    ),
                    Expanded(
                      child: AddressTextFormField(
                        controller: placeController!,
                        hintText: 'Place/City(Required) *',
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
                SizedBox(
                  height: height * 0.020,
                ),
                AddressTextFormField(
                  controller: stateController!,
                  hintText: 'State(Required) *',
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'State is required';
                    }
                    return null;
                  },
                ),
                SizedBox(
                  height: height * 0.020,
                ),
                AddressTextFormField(
                  controller: landmarkController!,
                  hintText: 'Landmark(Required) *',
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Landmark is required';
                    }
                    return null;
                  },
                ),
                SizedBox(
                  height: height * 0.025,
                ),
                SizedBox(
                  width: double.infinity,
                  child: Obx(
                    () => ElevatedButton(
                      onPressed: addresscontroller.isLoading.isTrue
                          ? null
                          : () async {
                              if (anFormKey.currentState!.validate()) {
                                addresscontroller.addAddress(
                                  nameController?.text,
                                  phoneController?.text,
                                  houseNameController?.text,
                                  int.parse(pincodeController?.text ?? '0'),
                                  placeController?.text,
                                  landmarkController?.text,
                                  stateController?.text,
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
                      child: addresscontroller.isLoading.isTrue
                          ? const CircularProgressIndicator()
                          : const Text(
                              'Save Address',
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
      ),
    );
  }
}
