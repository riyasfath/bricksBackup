import 'dart:io';
import 'package:bricksnmix/Screens/Seller/product_page.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class AddProduct extends StatefulWidget {
  const AddProduct({super.key});

  @override
  State<AddProduct> createState() => _AddProductState();
}

class _AddProductState extends State<AddProduct> {
  final ImagePicker picker = ImagePicker();
  List<XFile?> imageFileList = [];
  TextEditingController? productController;
  TextEditingController? descriptionController;
  TextEditingController? priceController;
  TextEditingController? categoryController;
  TextEditingController? subCategoryController;
  TextEditingController? noOfUnitsController;
  TextEditingController? minimumquantityController;
  TextEditingController? deliverychargeController;

  Future<void> pickImage() async {
    final List<XFile>? selectedImages = await picker.pickMultiImage();
    if (selectedImages != null) {
      setState(() {
        imageFileList.addAll(selectedImages);
      });
    }
  }

  void removeImage(int index) {
    setState(() {
      imageFileList.removeAt(index);
    });
  }

  @override
  void initState() {
    super.initState();
    productController = TextEditingController();
    descriptionController = TextEditingController();
    priceController = TextEditingController();
    categoryController = TextEditingController();
    subCategoryController = TextEditingController();
    noOfUnitsController = TextEditingController();
    minimumquantityController = TextEditingController();
    deliverychargeController = TextEditingController();
  }

  @override
  void dispose() {
    productController?.dispose();
    descriptionController?.dispose();
    priceController?.dispose();
    categoryController?.dispose();
    subCategoryController?.dispose();
    noOfUnitsController?.dispose();
    minimumquantityController?.dispose();
    deliverychargeController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var screeenSize = MediaQuery.of(context).size;
    // var width = screeenSize.width;
    var height = screeenSize.height;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Add Product",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Get.back();
            // Get.offAll(() => const ProductPage());
          },
        ),
        centerTitle: false,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            color: Appcolors.headerLineColor,
            height: 1,
            width: double.infinity,
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(
                left: 15,
                top: 20,
                right: 15,
                bottom: 20,
              ),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Product Name",
                      style: TextStyle(
                        color: Appcolors.textGrey,
                        fontSize: 16,
                      ),
                    ),
                    SizedBox(
                      height: height * 0.01,
                    ),
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Appcolors.textfieldColor,
                      ),
                      child: TextFormField(
                        controller: descriptionController,
                        decoration: const InputDecoration(
                          border: InputBorder.none,
                          hintText: 'Product name',
                          hintStyle: TextStyle(fontSize: 13),
                          contentPadding: EdgeInsets.symmetric(horizontal: 10),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: height * 0.01,
                    ),
                    const Text(
                      "Description",
                      style: TextStyle(
                        color: Appcolors.textGrey,
                        fontSize: 16,
                      ),
                    ),
                    SizedBox(
                      height: height * 0.01,
                    ),
                    Container(
                      height: height * 0.15,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Appcolors.textfieldColor,
                      ),
                      child: TextFormField(
                        controller: productController,
                        decoration: const InputDecoration(
                          border: InputBorder.none,
                          hintText: 'Product Description',
                          hintStyle: TextStyle(fontSize: 13),
                          contentPadding: EdgeInsets.symmetric(horizontal: 10),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: height * 0.01,
                    ),
                    const Text(
                      "Prize",
                      style: TextStyle(
                        color: Appcolors.textGrey,
                        fontSize: 16,
                      ),
                    ),
                    SizedBox(
                      height: height * 0.01,
                    ),
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Appcolors.textfieldColor,
                      ),
                      child: TextFormField(
                        controller: priceController,
                        decoration: const InputDecoration(
                          border: InputBorder.none,
                          hintText: 'Product Prize',
                          hintStyle: TextStyle(fontSize: 13),
                          contentPadding: EdgeInsets.symmetric(horizontal: 10),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: height * 0.01,
                    ),
                    const Text(
                      "Category",
                      style: TextStyle(
                        color: Appcolors.textGrey,
                        fontSize: 16,
                      ),
                    ),
                    SizedBox(
                      height: height * 0.01,
                    ),
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Appcolors.textfieldColor,
                      ),
                      child: TextFormField(
                        controller: categoryController,
                        decoration: const InputDecoration(
                          border: InputBorder.none,
                          hintText: 'Product Category',
                          hintStyle: TextStyle(fontSize: 13),
                          contentPadding: EdgeInsets.symmetric(horizontal: 10),
                          suffixIcon:
                              Icon(Icons.arrow_drop_down, color: Colors.black),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: height * 0.01,
                    ),
                    const Text(
                      "Sub Category",
                      style: TextStyle(
                        color: Appcolors.textGrey,
                        fontSize: 16,
                      ),
                    ),
                    SizedBox(
                      height: height * 0.01,
                    ),
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Appcolors.textfieldColor,
                      ),
                      child: TextFormField(
                        controller: subCategoryController,
                        decoration: const InputDecoration(
                          border: InputBorder.none,
                          hintText: 'Product Sub Category',
                          hintStyle: TextStyle(fontSize: 13),
                          contentPadding: EdgeInsets.symmetric(horizontal: 10),
                        ),
                      ),
                    ),

                    SizedBox(
                      height: height * 0.01,
                    ),
                    const Text(
                      "No. of Units",
                      style: TextStyle(
                        color: Appcolors.textGrey,
                        fontSize: 16,
                      ),
                    ),
                    SizedBox(
                      height: height * 0.01,
                    ),
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Appcolors.textfieldColor,
                      ),
                      child: TextFormField(
                        controller: noOfUnitsController,
                        decoration: const InputDecoration(
                          border: InputBorder.none,
                          hintText: 'No. of Units',
                          hintStyle: TextStyle(fontSize: 13),
                          contentPadding: EdgeInsets.symmetric(horizontal: 10),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: height * 0.01,
                    ),
                    SizedBox(
                      height: height * 0.01,
                    ),
                    const Text(
                      "Minimum Quantity",
                      style: TextStyle(
                        color: Appcolors.textGrey,
                        fontSize: 16,
                      ),
                    ),
                    SizedBox(
                      height: height * 0.01,
                    ),
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Appcolors.textfieldColor,
                      ),
                      child: TextFormField(
                        controller: minimumquantityController,
                        decoration: const InputDecoration(
                          border: InputBorder.none,
                          hintText: 'Minimum Quantity',
                          hintStyle: TextStyle(fontSize: 13),
                          contentPadding: EdgeInsets.symmetric(horizontal: 10),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: height * 0.01,
                    ),

                    SizedBox(
                      height: height * 0.01,
                    ),
                    const Text(
                      "Delivery Charge",
                      style: TextStyle(
                        color: Appcolors.textGrey,
                        fontSize: 16,
                      ),
                    ),
                    SizedBox(
                      height: height * 0.01,
                    ),
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Appcolors.textfieldColor,
                      ),
                      child: TextFormField(
                        controller: deliverychargeController,
                        decoration: const InputDecoration(
                          border: InputBorder.none,
                          hintText: 'Delivery Charge',
                          hintStyle: TextStyle(fontSize: 13),
                          contentPadding: EdgeInsets.symmetric(horizontal: 10),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: height * 0.01,
                    ),
                    const Text(
                      "Add Images",
                      style: TextStyle(
                        color: Appcolors.textGrey,
                        fontSize: 16,
                      ),
                    ),

                    Row(
                      children: [
                        Expanded(
                          child: SizedBox(
                            height: 120, // Adjust height based on your design
                            child: ListView.builder(
                              scrollDirection: Axis.horizontal,
                              itemCount: imageFileList.length,
                              itemBuilder: (context, index) {
                                return Stack(
                                  children: [
                                    Container(
                                      width: 100,
                                      margin: const EdgeInsets.only(right: 10),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(10),
                                        child: Image.file(
                                          File(imageFileList[index]!.path),
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                    ),
                                    Positioned(
                                      top: 2,
                                      right: 2,
                                      child: GestureDetector(
                                        onTap: () => removeImage(index),
                                        child: Container(
                                          padding: const EdgeInsets.all(3),
                                          decoration: BoxDecoration(
                                            color:
                                                Colors.black.withOpacity(0.5),
                                            shape: BoxShape.circle,
                                          ),
                                          child: const Icon(
                                            Icons.close,
                                            size: 18,
                                            color: Colors.white,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                );
                              },
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        GestureDetector(
                          onTap: pickImage,
                          child: Container(
                            width: 100,
                            height: 100,
                            decoration: BoxDecoration(
                              color: Colors.grey[300],
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Icon(
                              Icons.add,
                              size: 50,
                              color: Colors.grey[700],
                            ),
                          ),
                        ),
                      ],
                    ),

                    SizedBox(
                      height: height * 0.01,
                    ),

                    InkWell(
                      onTap: () {},
                      child: Container(
                        height: 50,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: Appcolors.forestGreen,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Center(
                          child: Text(
                            "PUBLISH",
                            style: TextStyle(
                              color: Appcolors.pureWhite,
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),

                    // ------------------------------------ end ---------------------------------------------
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
