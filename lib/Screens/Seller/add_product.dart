import 'package:bricksnmix/Controller/seller/categoryController.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';

class AddProduct extends StatefulWidget {
  const AddProduct({super.key});

  @override
  State<AddProduct> createState() => _AddProductState();
}

class _AddProductState extends State<AddProduct> {
  bool isExpanded = false;
  String selectedValue = "Select a value";
  final ImagePicker picker = ImagePicker();
  List<XFile?> imageFileList = [];
  TextEditingController? productController;
  TextEditingController? descriptionController;
  TextEditingController? priceController;
  TextEditingController? noOfUnitsController;
  TextEditingController? minimumquantityController;
  TextEditingController? deliverychargeController;

  final CategoriesController categoriesController =
      Get.put(CategoriesController());
  final SubcategoriesController subcategoriesController =
      Get.put(SubcategoriesController());

  @override
  void initState() {
    super.initState();
    productController = TextEditingController();
    descriptionController = TextEditingController();
    priceController = TextEditingController();
    noOfUnitsController = TextEditingController();
    minimumquantityController = TextEditingController();
    deliverychargeController = TextEditingController();

    categoriesController.fetchCategories();
  }

  void toggleContainer() {
    setState(() {
      isExpanded = !isExpanded;
    });

    // If expanding, make the API call
    if (isExpanded) {
      categoriesController.fetchCategories();
    }
  }

  void selectValue(String value) {
    setState(() {
      selectedValue = value;
      isExpanded = false; // Close the dropdown after selecting a value
    });
  }

  @override
  void dispose() {
    productController?.dispose();
    descriptionController?.dispose();
    priceController?.dispose();
    noOfUnitsController?.dispose();
    minimumquantityController?.dispose();
    deliverychargeController?.dispose();
    super.dispose();
  }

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
  Widget build(BuildContext context) {
    var screeenSize = MediaQuery.of(context).size;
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
                    SizedBox(height: height * 0.01),
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Appcolors.textfieldColor,
                      ),
                      child: TextFormField(
                        controller: productController,
                        decoration: const InputDecoration(
                          border: InputBorder.none,
                          hintText: 'Product name',
                          hintStyle: TextStyle(fontSize: 13),
                          contentPadding: EdgeInsets.symmetric(horizontal: 10),
                        ),
                      ),
                    ),
                    SizedBox(height: height * 0.01),
                    const Text(
                      "Description",
                      style: TextStyle(
                        color: Appcolors.textGrey,
                        fontSize: 16,
                      ),
                    ),
                    SizedBox(height: height * 0.01),
                    Container(
                      height: height * 0.15,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Appcolors.textfieldColor,
                      ),
                      child: TextFormField(
                        controller: descriptionController,
                        decoration: const InputDecoration(
                          border: InputBorder.none,
                          hintText: 'Product Description',
                          hintStyle: TextStyle(fontSize: 13),
                          contentPadding: EdgeInsets.symmetric(horizontal: 10),
                        ),
                      ),
                    ),
                    SizedBox(height: height * 0.01),
                    const Text(
                      "Price",
                      style: TextStyle(
                        color: Appcolors.textGrey,
                        fontSize: 16,
                      ),
                    ),
                    SizedBox(height: height * 0.01),
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Appcolors.textfieldColor,
                      ),
                      child: TextFormField(
                        controller: priceController,
                        decoration: const InputDecoration(
                          border: InputBorder.none,
                          hintText: 'Product Price',
                          hintStyle: TextStyle(fontSize: 13),
                          contentPadding: EdgeInsets.symmetric(horizontal: 10),
                        ),
                      ),
                    ),
                    SizedBox(height: height * 0.01),
                    const Text(
                      "Category",
                      style: TextStyle(
                        color: Appcolors.textGrey,
                        fontSize: 16,
                      ),
                    ),
                    SizedBox(height: height * 0.01),
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        GestureDetector(
                          onTap: toggleContainer,
                          child: Container(
                            height: 50,
                            padding: const EdgeInsets.symmetric(horizontal: 8),
                            decoration: const BoxDecoration(
                              color: Appcolors.textfieldColor,
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(8),
                                topRight: Radius.circular(8),
                              ),
                              // border: Border.all(color: Colors.grey),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(selectedValue),
                                Icon(
                                  isExpanded
                                      ? Icons.arrow_drop_up
                                      : Icons.arrow_drop_down,
                                ),
                              ],
                            ),
                          ),
                        ),
                        if (isExpanded)
                          Container(
                            decoration: const BoxDecoration(
                              color: Appcolors.textfieldColor,
                              borderRadius: BorderRadius.only(
                                bottomLeft: Radius.circular(8),
                                bottomRight: Radius.circular(8),
                              ),
                              // border: Border.all(color: Colors.grey),
                            ),
                            child: Obx(
                              () {
                                final CategoriesController controller =
                                    Get.put(CategoriesController());
                                if (controller.isLoading.value) {
                                  return const Center(
                                    child: CircularProgressIndicator(),
                                  );
                                }

                                if (controller.categoryList.isEmpty) {
                                  return const Center(
                                    child: Text('No categories found'),
                                  );
                                }

                                return ConstrainedBox(
                                  constraints: BoxConstraints(
                                    maxHeight:
                                        controller.categoryList.length > 5
                                            ? 200
                                            : double.infinity,
                                  ),
                                  child: ListView.builder(
                                    padding: const EdgeInsets.all(8),
                                    shrinkWrap: true,
                                    itemCount: controller.categoryList.length,
                                    itemBuilder: (context, index) {
                                      return ListTile(
                                        title: Text(controller
                                            .categoryList[index].name),
                                        onTap: () => selectValue(controller
                                            .categoryList[index].name),
                                      );
                                    },
                                  ),
                                );
                              },
                            ),
                          ),
                      ],
                    ),
                    SizedBox(height: height * 0.01),
                    const Text(
                      "Sub Category",
                      style: TextStyle(
                        color: Appcolors.textGrey,
                        fontSize: 16,
                      ),
                    ),
                    SizedBox(height: height * 0.01),
                    Obx(() {
                      return Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: Appcolors.textfieldColor,
                        ),
                        child: DropdownButton<String>(
                          value: subcategoriesController
                                  .selectedSubcategory.value.isNotEmpty
                              ? subcategoriesController
                                  .selectedSubcategory.value
                              : null,
                          hint: const Text('Select Subcategory'),
                          items: subcategoriesController.subcategories
                              .map((subcategory) => DropdownMenuItem<String>(
                                    value: subcategory,
                                    child: Text(subcategory),
                                  ))
                              .toList(),
                          onChanged: (value) {
                            subcategoriesController.selectedSubcategory.value =
                                value!;
                          },
                          isExpanded: true,
                          underline: SizedBox(),
                        ),
                      );
                    }),
                    SizedBox(height: height * 0.01),
                    const Text(
                      "No. of Units",
                      style: TextStyle(
                        color: Appcolors.textGrey,
                        fontSize: 16,
                      ),
                    ),
                    SizedBox(height: height * 0.01),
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
                    SizedBox(height: height * 0.01),
                    const Text(
                      "Minimum Quantity",
                      style: TextStyle(
                        color: Appcolors.textGrey,
                        fontSize: 16,
                      ),
                    ),
                    SizedBox(height: height * 0.01),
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
                    SizedBox(height: height * 0.01),
                    const Text(
                      "Delivery Charge",
                      style: TextStyle(
                        color: Appcolors.textGrey,
                        fontSize: 16,
                      ),
                    ),
                    SizedBox(height: height * 0.01),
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
                    SizedBox(height: height * 0.01),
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
                                                Appcolors.black.withOpacity(0.5),
                                            shape: BoxShape.circle,
                                          ),
                                          child: const Icon(
                                            Icons.close,
                                            size: 18,
                                            color: Appcolors.pureWhite,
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
                              color: Appcolors.grey.shade300,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Icon(
                              Icons.add,
                              size: 50,
                              color: Appcolors.grey.shade700,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: height * 0.01),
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
