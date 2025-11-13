import 'dart:io';
import 'package:bricksnmix/Controller/seller/SubCategoryController.dart';
import 'package:bricksnmix/Controller/seller/addproductController.dart';
import 'package:bricksnmix/Controller/seller/categoryController.dart';
import 'package:bricksnmix/domain/SubCategoryModel.dart';
import 'package:bricksnmix/domain/categoryModel.dart';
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
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  bool isCategoryExpanded = false;
  bool isSubcategoryExpanded = false;
  String selectedCategory = "Select a category";
  String selectedSubcategory = "Select a subcategory";
  final ImagePicker picker = ImagePicker();
  List<XFile?> imageFileList = [];
  late final TextEditingController? nameController;
  late final TextEditingController? descriptionController;
  late final TextEditingController? actualPriceController;
  late final TextEditingController? priceController;
  late final TextEditingController? categoryController;
  late final TextEditingController? subCategoryController;
  late final TextEditingController? noOfUnitsController;
  late final TextEditingController? minimumquantityController;
  late final TextEditingController? deliverychargeController;

  final CategoriesController categoriesController =
      Get.put(CategoriesController());
  final SubcategoriesController subcategoriesController =
      Get.put(SubcategoriesController());
  @override
  void dispose() {
    nameController?.dispose();
    descriptionController?.dispose();
    actualPriceController?.dispose();
    priceController?.dispose();
    noOfUnitsController?.dispose();
    minimumquantityController?.dispose();
    deliverychargeController?.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController();
    descriptionController = TextEditingController();
    actualPriceController = TextEditingController();
    priceController = TextEditingController();
    noOfUnitsController = TextEditingController();
    minimumquantityController = TextEditingController();
    deliverychargeController = TextEditingController();

    categoriesController.fetchCategories();
  }

  void toggleCategoryContainer() {
    setState(() {
      isCategoryExpanded = !isCategoryExpanded;
    });
    if (isCategoryExpanded) {
      categoriesController.fetchCategories();
    }
  }

  void toggleSubcategoryContainer() {
    setState(() {
      isSubcategoryExpanded = !isSubcategoryExpanded;
    });
    if (isSubcategoryExpanded &&
        categoriesController.selectedCategory.value != null) {
      subcategoriesController
          .fetchSubcategories(categoriesController.selectedCategory.value!.id);
    }
  }

  void selectCategory(CategoryModel category) {
    setState(() {
      selectedCategory = category.name;
      categoriesController.setSelectedCategory(category);
      isCategoryExpanded = false;
      selectedSubcategory = "Select a subcategory"; // Reset subcategory
      // Fetch subcategories for the selected category
      subcategoriesController.fetchSubcategories(category.id);
    });
  }

  void selectSubcategory(SubCategoryModel subcategory) {
    setState(() {
      selectedSubcategory = subcategory.name;
      isSubcategoryExpanded = false;
    });
  }

  Future<void> pickImage() async {
    final List<XFile> selectedImages = await picker.pickMultiImage();
    setState(() {
      imageFileList.addAll(selectedImages);
    });
  }

  void removeImage(int index) {
    setState(() {
      imageFileList.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    final AddProductController addProductController =
        Get.put(AddProductController());
    final formKey = GlobalKey<FormState>();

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
                child: Form(
                  key: formKey,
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
                      const SizedBox(
                        height: 15,
                      ),
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: Appcolors.textfieldColor,
                        ),
                        child: TextFormField(
                          controller: nameController,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Product Name is required';
                            }
                            return null;
                          },
                          decoration: const InputDecoration(
                            border: InputBorder.none,
                            hintText: 'Product name',
                            hintStyle: TextStyle(fontSize: 13),
                            contentPadding:
                                EdgeInsets.symmetric(horizontal: 10),
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: 15,
                      ),
                      const Text(
                        "Description",
                        style: TextStyle(
                          color: Appcolors.textGrey,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(
                        height: 15,
                      ),
                      Container(
                        height: 80,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: Appcolors.textfieldColor,
                        ),
                        child: TextFormField(
                          controller: descriptionController,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Product Description is required';
                            }
                            return null;
                          },
                          decoration: const InputDecoration(
                            border: InputBorder.none,
                            hintText: 'Product Description',
                            hintStyle: TextStyle(fontSize: 13),
                            contentPadding:
                                EdgeInsets.symmetric(horizontal: 10),
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: 15,
                      ),
                      const Text(
                        "Actual Price",
                        style: TextStyle(
                          color: Appcolors.textGrey,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(
                        height: 15,
                      ),
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: Appcolors.textfieldColor,
                        ),
                        child: TextFormField(
                          controller: actualPriceController,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Actual Price is required';
                            }
                            if (double.tryParse(value) == null) {
                              return 'Enter a valid number';
                            }
                            return null;
                          },
                          decoration: const InputDecoration(
                            border: InputBorder.none,
                            hintText: 'Actual Price',
                            hintStyle: TextStyle(fontSize: 13),
                            contentPadding:
                                EdgeInsets.symmetric(horizontal: 10),
                          ),
                        ),
                      ),

                      const SizedBox(
                        height: 15,
                      ),
                      const Text(
                        "Prize",
                        style: TextStyle(
                          color: Appcolors.textGrey,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(
                        height: 15,
                      ),
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: Appcolors.textfieldColor,
                        ),
                        child: TextFormField(
                          controller: priceController,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Product Price is required';
                            }
                            if (double.tryParse(value) == null) {
                              return 'Enter a valid number';
                            }
                            return null;
                          },
                          decoration: const InputDecoration(
                            border: InputBorder.none,
                            hintText: 'Product Prize',
                            hintStyle: TextStyle(fontSize: 13),
                            contentPadding:
                                EdgeInsets.symmetric(horizontal: 10),
                          ),
                        ),
                      ),

                      const SizedBox(
                        height: 15,
                      ),
                      const Text(
                        "Category",
                        style: TextStyle(
                          color: Appcolors.textGrey,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(
                        height: 15,
                      ),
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
                                child: CircularProgressIndicator(),
                              );
                            }

                            if (categoriesController.categoryList.isEmpty) {
                              return const Center(
                                child: Text('No categories found'),
                              );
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
                                    title: Text(category.name),
                                    onTap: () {
                                      selectCategory(category);
                                      addProductController.selectedCategoryId
                                          .value = category.id;
                                    },
                                  );
                                },
                              ),
                            );
                          }),
                        ),
                      const SizedBox(
                        height: 15,
                      ),
                      const Text(
                        "Subcategory",
                        style: TextStyle(
                          color: Appcolors.textGrey,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(
                        height: 15,
                      ),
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
                                child: CircularProgressIndicator(),
                              );
                            }

                            if (subcategoriesController
                                .subcategoryList.isEmpty) {
                              return const Center(
                                child: Text('No subcategories found'),
                              );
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
                                    title: Text(subcategory.name),
                                    onTap: () {
                                      selectSubcategory(subcategory);
                                      addProductController.selectedSubCategoryId
                                          .value = subcategory.id;
                                    },
                                  );
                                },
                              ),
                            );
                          }),
                        ),
                      const SizedBox(
                        height: 15,
                      ),
                      const Text(
                        "No. of Units",
                        style: TextStyle(
                          color: Appcolors.textGrey,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(
                        height: 15,
                      ),
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: Appcolors.textfieldColor,
                        ),
                        child: TextFormField(
                          controller: noOfUnitsController,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'No. of Units is required';
                            }
                            return null;
                          },
                          decoration: const InputDecoration(
                            border: InputBorder.none,
                            hintText: 'No. of Units',
                            hintStyle: TextStyle(fontSize: 13),
                            contentPadding:
                                EdgeInsets.symmetric(horizontal: 10),
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: 15,
                      ),
                      const Text(
                        "Minimum Quantity",
                        style: TextStyle(
                          color: Appcolors.textGrey,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(
                        height: 15,
                      ),
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: Appcolors.textfieldColor,
                        ),
                        child: TextFormField(
                          controller: minimumquantityController,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Minimum Quantity is required';
                            }
                            return null;
                          },
                          decoration: const InputDecoration(
                            border: InputBorder.none,
                            hintText: 'Minimum Quantity',
                            hintStyle: TextStyle(fontSize: 13),
                            contentPadding:
                                EdgeInsets.symmetric(horizontal: 10),
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: 15,
                      ),
                      const Text(
                        "Delivery Charge",
                        style: TextStyle(
                          color: Appcolors.textGrey,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(
                        height: 15,
                      ),
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: Appcolors.textfieldColor,
                        ),
                        child: TextFormField(
                          controller: deliverychargeController,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Delivery Charge is required';
                            }
                            return null;
                          },
                          decoration: const InputDecoration(
                            border: InputBorder.none,
                            hintText: 'Delivery Charge',
                            hintStyle: TextStyle(fontSize: 13),
                            contentPadding:
                                EdgeInsets.symmetric(horizontal: 10),
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: 15,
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
                              height: 120,
                              child: ListView.builder(
                                scrollDirection: Axis.horizontal,
                                itemCount: imageFileList.length,
                                itemBuilder: (context, index) {
                                  return Stack(
                                    children: [
                                      Container(
                                        width: 100,
                                        margin:
                                            const EdgeInsets.only(right: 10),
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(10),
                                        ),
                                        child: ClipRRect(
                                          borderRadius:
                                              BorderRadius.circular(10),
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
                                              color: Appcolors.black
                                                  .withOpacity(0.5),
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

                      const SizedBox(
                        height: 15,
                      ),

                      InkWell(
                        onTap: () async {
                          final valid = formKey.currentState!.validate();
                          if (valid) {
                            final subCategoryId = addProductController
                                    .selectedSubCategoryId.value ??
                                0;

                            String actualPriceString =
                                actualPriceController?.text ?? '0';
                            int actualPrice = int.parse(actualPriceString);

                            String priceString = priceController?.text ?? '0';
                            int price = int.parse(priceString);

                            String noOfUnitsString =
                                noOfUnitsController?.text ?? '0';
                            int noOfUnits = int.parse(noOfUnitsString);

                            String minQtyString =
                                minimumquantityController?.text ?? '0';
                            int minQty = int.parse(minQtyString);

                            String deliveryChargeString =
                                deliverychargeController?.text ?? '0';
                            int deliveryCharge =
                                int.parse(deliveryChargeString);

                            if (addProductController.selectedCategoryId.value !=
                                null) {
                              addProductController.isLoading.value =
                                  true; // Set loading to true

                              // Call the addProduct function
                              addProductController.addProduct(
                                nameController?.text,
                                descriptionController?.text,
                                actualPrice,
                                price,
                                noOfUnits,
                                minQty,
                                deliveryCharge,
                                addProductController.imageFileList,
                                addProductController.selectedCategoryId.value,
                                subCategoryId,
                              );

                              addProductController.isLoading.value =
                                  false; // Set loading to false after completion
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                    content: Text("Please select a category")),
                              );
                            }
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text("Invalid")),
                            );
                          }
                        },

                        // onTap: () {
                        //   final valid = formKey.currentState!.validate();
                        //   if (valid) {
                        //     final subCategoryId = addProductController
                        //             .selectedSubCategoryId.value ??
                        //         0;

                        //     String actualPriceString =
                        //         actualPriceController?.text ?? '0';
                        //     int actualPrice = int.parse(actualPriceString);

                        //     String priceString = priceController?.text ?? '0';
                        //     int price = int.parse(priceString);

                        //     String noOfUnitsString =
                        //         noOfUnitsController?.text ?? '0';
                        //     int noOfUnits = int.parse(noOfUnitsString);

                        //     String minQtyString =
                        //         minimumquantityController?.text ?? '0';
                        //     int minQty = int.parse(minQtyString);

                        //     String deliveryChargeString =
                        //         deliverychargeController?.text ?? '0';
                        //     int deliveryCharge =
                        //         int.parse(deliveryChargeString);

                        //     if (addProductController.selectedCategoryId.value !=
                        //         null) {
                        //       addProductController.addProduct(
                        //         nameController?.text,
                        //         descriptionController?.text,
                        //         actualPrice,
                        //         price,
                        //         noOfUnits,
                        //         minQty,
                        //         deliveryCharge,
                        //         addProductController.selectedCategoryId.value,
                        //         subCategoryId,
                        //       );
                        //     } else {
                        //       ScaffoldMessenger.of(context).showSnackBar(
                        //         const SnackBar(
                        //             content: Text("Please select a category")),
                        //       );
                        //     }
                        //   } else {
                        //     ScaffoldMessenger.of(context).showSnackBar(
                        //       const SnackBar(content: Text("Invalid")),
                        //     );
                        //   }
                        // },
                        child: Container(
                          height: 50,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: Appcolors.forestGreen,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Obx(
                            () => addProductController.isLoading.isTrue
                                ? const Center(
                                    child: SizedBox(
                                      height: 20,
                                      width: 20,
                                      child: CircularProgressIndicator(
                                        color: Appcolors.pureWhite,
                                        strokeWidth: 2,
                                      ),
                                    ),
                                  )
                                : const Center(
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
                      ),

                      // ------------------------------------ end ---------------------------------------------
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
