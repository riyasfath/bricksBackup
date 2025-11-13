import 'package:bricksnmix/Controller/HomeCategoryController.dart';
import 'package:bricksnmix/Screens/category/CategoryDetails/Category/CategoryDetailsMain.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CategoryDetailsCategory extends StatelessWidget {
  final HomeCategoryController homeCategoryController =
      Get.put(HomeCategoryController());

  CategoryDetailsCategory({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (homeCategoryController.isLoading.value) {
        return const Center(child: CircularProgressIndicator());
      }

      if (homeCategoryController.errorMessage.isNotEmpty) {
        return Center(child: Text(homeCategoryController.errorMessage.value));
      }

      if (homeCategoryController.categories.isEmpty) {
        return const Center(child: Text('No categories found'));
      }

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: const [
              SizedBox(width: 5),
              Text(
                "Categories",
                style: TextStyle(
                  color: Appcolors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          GridView.builder(
            padding: const EdgeInsets.all(5),
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              childAspectRatio: 0.65, // more height per item
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
            ),
            itemCount: homeCategoryController.categories.length,
            itemBuilder: (context, index) {
              var category = homeCategoryController.categories[index];

              return InkWell(
                onTap: () {
                  homeCategoryController.fetchCategories();
                  homeCategoryController.selectedIndex(index);
                  homeCategoryController
                      .fetchSubCategoriesWithCategory(category.id);
                  homeCategoryController
                      .getProductsUsingCategoryId(category.id);

                  Get.to(() => CategoryDetailsMain(categoryId: category.id));
                },
                child: Column(
                  children: [
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        // Outer Circle
                        Container(
                          width: 75,
                          height: 75,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color:
                                  homeCategoryController.selectedIndex.value ==
                                          index
                                      ? Appcolors.forestGreen
                                      : Appcolors.grey,
                              width: 2.5,
                            ),
                          ),
                        ),

                        // Inner Circle
                        Container(
                          width: 65,
                          height: 65,
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: Appcolors.grey,
                              width: 1.5,
                            ),
                            shape: BoxShape.circle,
                          ),
                          child: ClipOval(
                            child: category.image != null &&
                                    category.image!.isNotEmpty
                                ? Image.network(
                                    Uri.tryParse(category.image!)?.isAbsolute ==
                                            true
                                        ? category.image!
                                        : Uri.parse(category.image!
                                                .replaceFirst(
                                                    RegExp(r'^/+'), ""))
                                            .toString(),
                                    fit: BoxFit.cover,
                                    width: double.infinity,
                                    height: double.infinity,
                                    loadingBuilder:
                                        (context, child, loadingProgress) {
                                      if (loadingProgress == null) {
                                        return child;
                                      } else {
                                        return const Center(
                                          child: CircularProgressIndicator(),
                                        );
                                      }
                                    },
                                    errorBuilder: (context, error, stackTrace) {
                                      return Image.asset(
                                        Assets.noImageAvailable,
                                        fit: BoxFit.cover,
                                      );
                                    },
                                  )
                                : Image.asset(
                                    Assets.noImageAvailable,
                                    fit: BoxFit.cover,
                                  ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    SizedBox(
                      height: 30, // Fixed space for text
                      child: Text(
                        category.name,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis, // prevent overflow
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      );
    });
  }
}
