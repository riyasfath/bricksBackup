import 'package:bricksnmix/Controller/AddressController.dart';
import 'package:bricksnmix/Controller/dropdown_controller/countrystateController.dart';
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
  final CountryStateController countryStateController =
      Get.put(CountryStateController());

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

    final anFormKey = GlobalKey<FormState>();
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Add Delivery Address'.tr,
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
                  hintText: 'Full Name(Required) *'.tr,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Full Name is required'.tr;
                    }
                    return null;
                  },
                ),
                const SizedBox(
                  height: 15,
                ),
                AddressTextFormField(
                  controller: phoneController!,
                  hintText: 'Phone Number (Required) *',
                  keyboardType: TextInputType.phone,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Phone number is required'.tr;
                    }
                    if (value.length != 10 ||
                        !RegExp(r'^[0-9]+$').hasMatch(value)) {
                      return 'Please enter a valid 10-digit phone number';
                    }
                    return null;
                  },
                ),
                const SizedBox(
                  height: 15,
                ),
                AddressTextFormField(
                  controller: houseNameController!,
                  hintText: 'House No., Building Name(Required) *'.tr,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'House Number is required'.tr;
                    }
                    return null;
                  },
                ),
                const SizedBox(
                  height: 15,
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
                          if (!RegExp(r'^\d{6}$').hasMatch(value)) {
                            return 'Pincode must be 6 digits';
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
                Obx(() => DropdownButtonFormField<String>(
                      initialValue: countryStateController
                              .selectedCountry.value.isNotEmpty
                          ? countryStateController.selectedCountry.value
                          : null, // Ensure it stays prefilled
                      decoration: const InputDecoration(
                        border: OutlineInputBorder(
                          borderSide: BorderSide(color: Appcolors.grey),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Appcolors.grey),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide:
                              BorderSide(color: Appcolors.green, width: 2),
                        ),
                        hintText: 'Select Country *',
                        hintStyle: TextStyle(
                          fontSize: 13,
                        ),
                      ),
                      style: const TextStyle(
                        color: Appcolors.green,
                      ),
                      items: countryStateController.countryList
                          .map((country) => DropdownMenuItem(
                                value: country.name,
                                child: Text(
                                  country.name,
                                  style: const TextStyle(
                                    color: Appcolors.black,
                                  ),
                                ),
                              ))
                          .toList(),
                      onChanged: (value) {
                        countryStateController.selectCountry(value!);
                        countryStateController.selectedState.value =
                            ''; // Reset state when country changes
                      },
                      validator: (value) => value == null || value.isEmpty
                          ? 'Country is required'
                          : null,
                    )),
                const SizedBox(height: 15),
                Obx(() => DropdownButtonFormField<String>(
                      initialValue:
                          countryStateController.selectedState.value.isNotEmpty
                              ? countryStateController.selectedState.value
                              : null, // Ensure it stays prefilled
                      decoration: const InputDecoration(
                        border: OutlineInputBorder(
                          borderSide: BorderSide(color: Appcolors.grey),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Appcolors.grey),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide:
                              BorderSide(color: Appcolors.green, width: 2),
                        ),
                        hintText: 'Select State *',
                        hintStyle: TextStyle(
                          fontSize: 13,
                        ),
                      ),
                      style: const TextStyle(
                        color: Appcolors.green,
                      ),
                      items: countryStateController.stateList
                          .map((state) => DropdownMenuItem(
                                value: state.name,
                                child: Text(
                                  state.name,
                                  style: const TextStyle(
                                    color: Appcolors.black,
                                  ),
                                ),
                              ))
                          .toList(),
                      onChanged: (value) {
                        countryStateController.selectState(value!);
                      },
                      validator: (value) => value == null || value.isEmpty
                          ? 'State is required'
                          : null,
                    )),
                const SizedBox(height: 15),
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
                const SizedBox(
                  height: 20,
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
                                  countryStateController.selectedState.value,
                                  countryStateController.selectedCountry.value,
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
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: addresscontroller.isLoading.isTrue
                          ? const CircularProgressIndicator()
                          : const Text(
                              'Save Address',
                              style: TextStyle(
                                fontSize: 15,
                                color: Appcolors.pureWhite,
                                fontWeight: FontWeight.w600,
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
