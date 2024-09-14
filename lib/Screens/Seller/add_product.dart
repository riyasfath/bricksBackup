import 'dart:io';
import 'package:bricksnmix/Controller/seller/SubCategoryController.dart';
import 'package:bricksnmix/Controller/seller/categoryController.dart';
import 'package:bricksnmix/domain/SubCategoryModel.dart';
import 'package:bricksnmix/domain/categoryModel.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class AddProduct extends StatefulWidget {
  const AddProduct({super.key});

  @override
  State<AddProduct> createState() => _AddProductState();
}

class _AddProductState extends State<AddProduct> {
  // bool isExpanded = false;
  // String selectedValue = "Select a value";
  bool isCategoryExpanded = false;
  bool isSubcategoryExpanded = false;
  String selectedCategory = "Select a category";
  String selectedSubcategory = "Select a subcategory";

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

  // void toggleContainer() {
  //   setState(() {
  //     isExpanded = !isExpanded;
  //   });

  //   // If expanding, make the API call
  //   if (isExpanded) {
  //     categoriesController.fetchCategories();
  //   }
  // }

  // void selectValue(String value) {
  //   setState(() {
  //     selectedValue = value;
  //     isExpanded = false; // Close the dropdown after selecting a value
  //   });
  // }
  void toggleCategoryContainer() {
    setState(() {
      isCategoryExpanded = !isCategoryExpanded;
    });

    // If expanding, make the API call to fetch categories
    if (isCategoryExpanded) {
      categoriesController.fetchCategories();
    }
  }

  void toggleSubcategoryContainer() {
    setState(() {
      isSubcategoryExpanded = !isSubcategoryExpanded;
    });

    // If expanding, fetch subcategories based on selected category
    if (isSubcategoryExpanded &&
        categoriesController.selectedCategory.value != null) {
      subcategoriesController
          .fetchSubcategories(categoriesController.selectedCategory.value!.id!);
    }
  }

  void selectCategory(CategoryModel category) {
    setState(() {
      selectedCategory = category.name!;
      categoriesController.setSelectedCategory(category);
      isCategoryExpanded = false;
      selectedSubcategory = "Select a subcategory"; // Reset subcategory
      // Fetch subcategories for the selected category
      subcategoriesController.fetchSubcategories(category.id!);
    });
  }

  void selectSubcategory(Subcategorymodel subcategory) {
    setState(() {
      selectedSubcategory = subcategory.name!;
      isSubcategoryExpanded =
          false; // Close the dropdown after selecting a value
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
                    // SizedBox(height: height * 0.01),
                    // Column(
                    //   mainAxisSize: MainAxisSize.min,
                    //   children: [
                    //     GestureDetector(
                    //       onTap: toggleContainer,
                    //       child: Container(
                    //         height: 50,
                    //         padding: const EdgeInsets.symmetric(horizontal: 8),
                    //         decoration: const BoxDecoration(
                    //           color: Appcolors.textfieldColor,
                    //           borderRadius: BorderRadius.only(
                    //             topLeft: Radius.circular(8),
                    //             topRight: Radius.circular(8),
                    //           ),
                    //           // border: Border.all(color: Colors.grey),
                    //         ),
                    //         child: Row(
                    //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    //           children: [
                    //             Text(selectedValue),
                    //             Icon(
                    //               isExpanded
                    //                   ? Icons.arrow_drop_up
                    //                   : Icons.arrow_drop_down,
                    //             ),
                    //           ],
                    //         ),
                    //       ),
                    //     ),
                    //     if (isExpanded)
                    //       Container(
                    //         decoration: const BoxDecoration(
                    //           color: Appcolors.textfieldColor,
                    //           borderRadius: BorderRadius.only(
                    //             bottomLeft: Radius.circular(8),
                    //             bottomRight: Radius.circular(8),
                    //           ),
                    //           // border: Border.all(color: Colors.grey),
                    //         ),
                    //         child: Obx(
                    //           () {
                    //             final CategoriesController controller =
                    //                 Get.put(CategoriesController());
                    //             if (controller.isLoading.value) {
                    //               return const Center(
                    //                 child: CircularProgressIndicator(),
                    //               );
                    //             }

                    //             if (controller.categoryList.isEmpty) {
                    //               return const Center(
                    //                 child: Text('No categories found'),
                    //               );
                    //             }

                    //             return ConstrainedBox(
                    //               constraints: BoxConstraints(
                    //                 maxHeight:
                    //                     controller.categoryList.length > 5
                    //                         ? 200
                    //                         : double.infinity,
                    //               ),
                    //               child: ListView.builder(
                    //                 padding: const EdgeInsets.all(8),
                    //                 shrinkWrap: true,
                    //                 itemCount: controller.categoryList.length,
                    //                 itemBuilder: (context, index) {
                    //                   return ListTile(
                    //                     title: Text(controller
                    //                         .categoryList[index].name),
                    //                     onTap: () => selectValue(controller
                    //                         .categoryList[index].name),
                    //                   );
                    //                 },
                    //               ),
                    //             );
                    //           },
                    //         ),
                    //       ),
                    //   ],
                    // ),
                    // SizedBox(height: height * 0.01),
                    // const Text(
                    //   "Sub Category",
                    //   style: TextStyle(
                    //     color: Appcolors.textGrey,
                    //     fontSize: 16,
                    //   ),
                    // ),
                    // SizedBox(
                    //   height: height * 0.01,
                    // ),
                    // Container(
                    //   decoration: BoxDecoration(
                    //     borderRadius: BorderRadius.circular(10),
                    //     color: Appcolors.textfieldColor,
                    //   ),
                    //   child: TextFormField(
                    //     controller: subCategoryController,
                    //     decoration: const InputDecoration(
                    //       border: InputBorder.none,
                    //       hintText: 'Product Sub Category',
                    //       hintStyle: TextStyle(fontSize: 13),
                    //       contentPadding: EdgeInsets.symmetric(horizontal: 10),
                    //     ),
                    //   ),
                    // ),
                    SizedBox(height: height * 0.01),
                    const Text(
                      "Category",
                      style: TextStyle(
                        color: Appcolors.textGrey,
                        fontSize: 16,
                      ),
                    ),
                    SizedBox(height: height * 0.01),
                    GestureDetector(
                      onTap: toggleCategoryContainer,
                      child: Container(
                        height: 50,
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        decoration: const BoxDecoration(
                          color: Appcolors.textfieldColor,
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(8),
                            topRight: Radius.circular(8),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(selectedCategory),
                            Icon(
                              isCategoryExpanded
                                  ? Icons.arrow_drop_up
                                  : Icons.arrow_drop_down,
                            ),
                          ],
                        ),
                      ),
                    ),
                    if (isCategoryExpanded)
                      Container(
                        decoration: const BoxDecoration(
                          color: Appcolors.textfieldColor,
                          borderRadius: BorderRadius.only(
                            bottomLeft: Radius.circular(8),
                            bottomRight: Radius.circular(8),
                          ),
                        ),
                        child: Obx(() {
                          if (categoriesController.isLoading.value) {
                            return const Center(
                                child: CircularProgressIndicator());
                          }

                          if (categoriesController.categoryList.isEmpty) {
                            return const Center(
                                child: Text('No categories found'));
                          }

                          return ConstrainedBox(
                            constraints: BoxConstraints(
                              maxHeight:
                                  categoriesController.categoryList.length > 5
                                      ? 200
                                      : double.infinity,
                            ),
                            child: ListView.builder(
                              padding: const EdgeInsets.all(8),
                              shrinkWrap: true,
                              itemCount:
                                  categoriesController.categoryList.length,
                              itemBuilder: (context, index) {
                                final category =
                                    categoriesController.categoryList[index];
                                return ListTile(
                                  title: Text(category.name!),
                                  onTap: () => selectCategory(category),
                                );
                              },
                            ),
                          );
                        }),
                      ),
                    SizedBox(height: height * 0.02),
                    const Text(
                      "Subcategory",
                      style: TextStyle(
                        color: Appcolors.textGrey,
                        fontSize: 16,
                      ),
                    ),
                    SizedBox(height: height * 0.01),
                    GestureDetector(
                      onTap: toggleSubcategoryContainer,
                      child: Container(
                        height: 50,
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        decoration: const BoxDecoration(
                          color: Appcolors.textfieldColor,
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(8),
                            topRight: Radius.circular(8),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(selectedSubcategory),
                            Icon(
                              isSubcategoryExpanded
                                  ? Icons.arrow_drop_up
                                  : Icons.arrow_drop_down,
                            ),
                          ],
                        ),
                      ),
                    ),
                    if (isSubcategoryExpanded)
                      Container(
                        decoration: const BoxDecoration(
                          color: Appcolors.textfieldColor,
                          borderRadius: BorderRadius.only(
                            bottomLeft: Radius.circular(8),
                            bottomRight: Radius.circular(8),
                          ),
                        ),
                        child: Obx(() {
                          if (subcategoriesController.isLoading.value) {
                            return const Center(
                                child: CircularProgressIndicator());
                          }

                          if (subcategoriesController.subcategoryList.isEmpty) {
                            return const Center(
                                child: Text('No subcategories found'));
                          }

                          return ConstrainedBox(
                            constraints: BoxConstraints(
                              maxHeight: subcategoriesController
                                          .subcategoryList.length >
                                      5
                                  ? 200
                                  : double.infinity,
                            ),
                            child: ListView.builder(
                              padding: const EdgeInsets.all(8),
                              shrinkWrap: true,
                              itemCount: subcategoriesController
                                  .subcategoryList.length,
                              itemBuilder: (context, index) {
                                final subcategory = subcategoriesController
                                    .subcategoryList[index];
                                return ListTile(
                                  title: Text(subcategory.name!),
                                  onTap: () => selectSubcategory(subcategory),
                                );
                              },
                            ),
                          );
                        }),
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
