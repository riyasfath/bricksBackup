import 'package:bricksnmix/generated/appColors.dart';
import 'package:flutter/material.dart';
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
    var screenSize = MediaQuery.of(context).size;
    var width = screenSize.width;
    var height = screenSize.height;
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
          child: Column(
            children: [
              Container(
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.all(
                    Radius.circular(5.0),
                  ),
                  border: Border.all(color: Appcolors.grey),
                ),
                child: TextFormField(
                  controller: nameController,
                  decoration: const InputDecoration(
                    border: InputBorder.none,
                    hintText: 'Full Name(Required) *',
                    hintStyle: TextStyle(fontSize: 13),
                    contentPadding: EdgeInsets.symmetric(horizontal: 10),
                  ),
                ),
              ),
              SizedBox(
                height: height * 0.020,
              ),
              Container(
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.all(
                    Radius.circular(5.0),
                  ),
                  border: Border.all(color: Appcolors.grey),
                ),
                child: TextFormField(
                  controller: phoneController,
                  decoration: const InputDecoration(
                    border: InputBorder.none,
                    hintText: 'Phone Number(Required) *',
                    hintStyle: TextStyle(fontSize: 13),
                    contentPadding: EdgeInsets.symmetric(horizontal: 10),
                  ),
                ),
              ),
              SizedBox(
                height: height * 0.020,
              ),
              Container(
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.all(
                    Radius.circular(5.0),
                  ),
                  border: Border.all(color: Appcolors.grey),
                ),
                child: TextFormField(
                  controller: houseNameController,
                  decoration: const InputDecoration(
                    border: InputBorder.none,
                    hintText: 'House No., Building Name(Required) *',
                    hintStyle: TextStyle(fontSize: 13),
                    contentPadding: EdgeInsets.symmetric(horizontal: 10),
                  ),
                ),
              ),
              SizedBox(
                height: height * 0.020,
              ),
              Row(
                children: [
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: const BorderRadius.all(
                          Radius.circular(5.0),
                        ),
                        border: Border.all(color: Appcolors.grey),
                      ),
                      child: TextFormField(
                        controller: pincodeController,
                        decoration: const InputDecoration(
                          border: InputBorder.none,
                          hintText: 'Pincode(Required) *',
                          hintStyle: TextStyle(fontSize: 13),
                          contentPadding: EdgeInsets.symmetric(horizontal: 10),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: const BorderRadius.all(
                          Radius.circular(5.0),
                        ),
                        border: Border.all(color: Appcolors.grey),
                      ),
                      child: TextFormField(
                        controller: placeController,
                        decoration: const InputDecoration(
                          border: InputBorder.none,
                          hintText: 'Place/City(Required) *',
                          hintStyle: TextStyle(fontSize: 13),
                          contentPadding: EdgeInsets.symmetric(horizontal: 10),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: height * 0.020,
              ),
              Row(
                children: [
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: const BorderRadius.all(
                          Radius.circular(5.0),
                        ),
                        border: Border.all(color: Appcolors.grey),
                      ),
                      child: TextFormField(
                        controller: stateController,
                        decoration: const InputDecoration(
                          border: InputBorder.none,
                          hintText: 'State(Required) *',
                          hintStyle: TextStyle(fontSize: 13),
                          contentPadding: EdgeInsets.symmetric(horizontal: 10),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: const BorderRadius.all(
                          Radius.circular(5.0),
                        ),
                        border: Border.all(color: Appcolors.grey),
                      ),
                      child: TextFormField(
                        controller: countryController,
                        decoration: const InputDecoration(
                          border: InputBorder.none,
                          hintText: 'Country(Required) *',
                          hintStyle: TextStyle(fontSize: 13),
                          contentPadding: EdgeInsets.symmetric(horizontal: 10),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: height * 0.020,
              ),
              Container(
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.all(
                    Radius.circular(5.0),
                  ),
                  border: Border.all(color: Appcolors.grey),
                ),
                child: TextFormField(
                  controller: landmarkController,
                  decoration: const InputDecoration(
                    border: InputBorder.none,
                    hintText: 'Add nearby Landmark(Required) *',
                    hintStyle: TextStyle(fontSize: 13),
                    contentPadding: EdgeInsets.symmetric(horizontal: 10),
                  ),
                ),
              ),
              SizedBox(
                height: height * 0.025,
              ),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {},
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
                  child: const Text(
                    'Save Address',
                    style: TextStyle(
                      fontSize: 20,
                      color: Appcolors.pureWhite,
                      fontWeight: FontWeight.bold,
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
}
