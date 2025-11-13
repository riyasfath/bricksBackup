import 'package:bricksnmix/Controller/dropdown_controller/countrystateController.dart';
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
  final editAddressController = Get.find<EditAddressController>();
  final CountryStateController countryStateController =
      Get.put(CountryStateController());

  TextEditingController nameController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController houseNameController = TextEditingController();
  TextEditingController pincodeController = TextEditingController();
  TextEditingController placeController = TextEditingController();
  TextEditingController countryController = TextEditingController();
  TextEditingController stateController = TextEditingController();
  TextEditingController landmarkController = TextEditingController();

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    fetchAddressData();
  }

  void fetchAddressData() async {
    await editAddressController.getAddressById(widget.addressId);
    if (editAddressController.addressList.isNotEmpty) {
      final address = editAddressController.addressList.first;
      setState(() {
        nameController.text = address.name;
        phoneController.text = address.mobile;
        houseNameController.text = address.houseName;
        pincodeController.text = address.pincode.toString();
        placeController.text = address.city;
        countryController.text = address.country;
        stateController.text = address.state;
        landmarkController.text = address.landmark;
      });
    }
  }

  @override
  void dispose() {
    nameController.dispose();
    phoneController.dispose();
    houseNameController.dispose();
    pincodeController.dispose();
    placeController.dispose();
    stateController.dispose();
    landmarkController.dispose();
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
          onPressed: () => Get.back(),
        ),
      ),
      body: GetBuilder<EditAddressController>(
        builder: (controller) {
          if (controller.getAddressLoading.isTrue) {
            return const Center(child: CircularProgressIndicator());
          } else if (controller.addressList.isEmpty) {
            return const Center(child: Text('No address found.'));
          }

          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: SingleChildScrollView(
              child: Form(
                key: formKey,
                child: Column(
                  children: [
                    AddressTextFormField(
                      controller: nameController,
                      hintText: 'Full Name (Required) *',
                      validator: (value) =>
                          value!.isEmpty ? 'Full Name is required' : null,
                    ),
                    SizedBox(height: screenSize.height * 0.020),
                    AddressTextFormField(
                      controller: phoneController,
                      hintText: 'Phone Number (Required) *',
                      keyboardType: TextInputType.phone,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      validator: (value) {
                        if (value!.isEmpty) return 'Phone Number is required';
                        if (value.length < 7 || value.length > 15) {
                          return 'Phone Number must be between 7 and 15 digits';
                        }
                        if (!RegExp(r'^\+?[1-9]\d{1,14}$').hasMatch(value)) {
                          return 'Enter a valid phone number';
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: screenSize.height * 0.020),
                    AddressTextFormField(
                      controller: houseNameController,
                      hintText: 'House No., Building Name (Required) *',
                      validator: (value) =>
                          value!.isEmpty ? 'House Number is required' : null,
                    ),
                    SizedBox(height: screenSize.height * 0.020),
                    Row(
                      children: [
                        Expanded(
                          child: AddressTextFormField(
                            controller: pincodeController,
                            hintText: 'Pincode (Required) *',
                            keyboardType: TextInputType.number,
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly
                            ],
                            validator: (value) =>
                                value!.isEmpty ? 'Pincode is required' : null,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: AddressTextFormField(
                            controller: placeController,
                            hintText: 'Place/City (Required) *',
                            validator: (value) =>
                                value!.isEmpty ? 'Place is required' : null,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: screenSize.height * 0.020),
                    Obx(() => _buildTextField(
                          null,
                          "Select Country",
                          dropdownItems: countryStateController.countryList
                              .map((c) => c.name)
                              .toList(),
                          selectedValue: countryController.text.isEmpty
                              ? null
                              : countryController.text,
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
                    SizedBox(height: screenSize.height * 0.020),
                    Obx(() => _buildTextField(
                          null,
                          "Select State",
                          dropdownItems: countryStateController.stateList
                              .map((s) => s.name)
                              .toList(),
                          selectedValue: stateController.text.isEmpty
                              ? null
                              : stateController.text,
                          onChanged: (String? newValue) {
                            if (newValue != null) {
                              countryStateController.selectState(newValue);
                              stateController.text = newValue;
                            }
                          },
                        )),
                    SizedBox(height: screenSize.height * 0.020),
                    AddressTextFormField(
                      controller: landmarkController,
                      hintText: 'Landmark (Required) *',
                      validator: (value) =>
                          value!.isEmpty ? 'Landmark is required' : null,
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
                                        name: nameController.text,
                                        mobileNumber: phoneController.text,
                                        houseName: houseNameController.text,
                                        pincode:
                                            int.parse(pincodeController.text),
                                        city: placeController.text,
                                        landmark: landmarkController.text,
                                        state: stateController.text,
                                        country: countryController.text);
                                  }
                                },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Appcolors.forestGreen,
                            foregroundColor: Appcolors.white,
                            elevation: 5,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 30, vertical: 15),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10)),
                          ),
                          child: controller.isLoading.isTrue
                              ? const CircularProgressIndicator()
                              : const Text(
                                  'Update Address',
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
          );
        },
      ),
    );
  }

  Widget _buildTextField(
    TextEditingController? controller,
    String hintText, {
    List<String>? dropdownItems,
    String? selectedValue,
    void Function(String?)? onChanged,
  }) {
    if (dropdownItems != null) {
      return DropdownButtonFormField<String>(
        initialValue: selectedValue,
        decoration: InputDecoration(
          hintText: hintText,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.0),
          ),
        ),
        items: dropdownItems
            .map((String item) => DropdownMenuItem<String>(
                  value: item,
                  child: Text(item),
                ))
            .toList(),
        onChanged: onChanged,
      );
    }
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        hintText: hintText,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.0),
        ),
      ),
    );
  }
}
