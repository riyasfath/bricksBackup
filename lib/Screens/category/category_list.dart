import 'package:bricksnmix/Controller/HomeCategoryController.dart';
import 'package:bricksnmix/Screens/category_sub/subcategory.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CategoryList extends StatelessWidget {
  final HomeCategoryController homeCategoryController =
      Get.put(HomeCategoryController());

  final double width;
  final double height;

  CategoryList({super.key, required this.width, required this.height});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      // homeCategoryController.onInit();
      if (homeCategoryController.isLoading.value) {
        return const Center(child: CircularProgressIndicator());
      }

      if (homeCategoryController.errorMessage.isNotEmpty) {
        return Center(child: Text(homeCategoryController.errorMessage.value));
      }

      if (homeCategoryController.categories.isEmpty) {
        return const Center(child: Text('No categories found'));
      }
      return ListView.builder(
        itemCount: homeCategoryController.categories.length,
        itemBuilder: (context, index) {
          var category = homeCategoryController.categories[index];
          return InkWell(
            onTap: () {
              homeCategoryController.fetchSubCategoriesWithCategory(category.id);
              // Get.to(() => const ShoppingPage());
              Get.to(() => SubCategoriesScreen(
                    categoryName: category.name,
                  ));
            },
            child: Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 8.0, vertical: 5.0),
              child: Container(
                height: 50,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Appcolors.grey),
                ),
                child: Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: homeCategoryController.categories[index].image !=
                                  null &&
                              homeCategoryController
                                  .categories[index].image!.isNotEmpty
                          ? Image.network(
                              Uri.tryParse(homeCategoryController
                                              .categories[index].image!)
                                          ?.isAbsolute ==
                                      true
                                  ? homeCategoryController
                                      .categories[index].image!
                                  : Uri.parse(homeCategoryController
                                          .categories[index].image!
                                          .replaceFirst(RegExp(r'^/+'), ""))
                                      .toString(),
                              height: 30,
                              width: 30,
                              fit: BoxFit.cover,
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
                                return Image.asset(Assets.noImageAvailable);
                              },
                            )
                          : Image.asset(Assets.noImageAvailable),
                    ),
                    Expanded(
                      child: Text(
                        category.name,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: Appcolors.black,
                        ),
                      ),
                    ),
                    const Padding(
                      padding: EdgeInsets.only(right: 8.0),
                      child: Icon(
                        Icons.arrow_forward_ios,
                        size: 16,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      );
    });
  }
}
