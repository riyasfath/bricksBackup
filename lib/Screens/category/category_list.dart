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
      if (homeCategoryController.isLoading.value) {
        return const Center(child: CircularProgressIndicator());
      }

      if (homeCategoryController.errorMessage.isNotEmpty) {
        return Center(child: Text(homeCategoryController.errorMessage.value));
      }

      if (homeCategoryController.categories.isEmpty) {
        return const Center(child: Text('No categories found'));
      }

      return ListView.separated(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
        itemCount: homeCategoryController.categories.length,
        separatorBuilder: (context, index) => const SizedBox(height: 8),
        itemBuilder: (context, index) {
          var category = homeCategoryController.categories[index];

          return InkWell(
            borderRadius: BorderRadius.circular(10),
            onTap: () {
              homeCategoryController
                  .fetchSubCategoriesWithCategory(category.id);
              Get.to(() => SubCategoriesScreen(categoryName: category.name));
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Appcolors.grey.shade300),
                color: Appcolors.pureWhite,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(6),
                    child: category.image != null && category.image!.isNotEmpty
                        ? Image.network(
                            Uri.tryParse(category.image!)?.isAbsolute == true
                                ? category.image!
                                : Uri.parse(category.image!
                                        .replaceFirst(RegExp(r'^/+'), ""))
                                    .toString(),
                            height: 40,
                            width: 40,
                            fit: BoxFit.cover,
                            loadingBuilder: (context, child, progress) {
                              if (progress == null) return child;
                              return Container(
                                height: 40,
                                width: 40,
                                alignment: Alignment.center,
                                child: const SizedBox(
                                  height: 18,
                                  width: 18,
                                  child:
                                      CircularProgressIndicator(strokeWidth: 2),
                                ),
                              );
                            },
                            errorBuilder: (context, error, stackTrace) {
                              return Image.asset(
                                Assets.noImageAvailable,
                                height: 40,
                                width: 40,
                                fit: BoxFit.cover,
                              );
                            },
                          )
                        : Image.asset(
                            Assets.noImageAvailable,
                            height: 40,
                            width: 40,
                            fit: BoxFit.cover,
                          ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      category.name,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Appcolors.black,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const Icon(Icons.arrow_forward_ios,
                      size: 16, color: Appcolors.grey),
                ],
              ),
            ),
          );
        },
      );
    });
  }
}
