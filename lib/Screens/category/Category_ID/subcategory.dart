import 'package:bricksnmix/Controller/HomeCategoryController.dart';
import 'package:bricksnmix/designs/ResponsiveInfo.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CategoryIdSubcategory extends StatelessWidget {
  final int categoryId;
  final HomeCategoryController controller = Get.put(HomeCategoryController());
  CategoryIdSubcategory({super.key, required this.categoryId}) {
    print("Fetching subcategories for categoryId: $categoryId"); // Debugging
    controller.fetchSubCategoriesWithCategory(categoryId);
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.isSubcategoryWithCategoryLoading.isTrue) {
        return const Center(child: CircularProgressIndicator());
      }

      if (controller.subCategorywithCategoryList.isEmpty) {
        return const Center(child: Text('No Subcategories Found'));
      }

      const int columns = 4;

      double gridHeight =
          (controller.subCategorywithCategoryList.length / columns).ceil() *
              130;

      return Container(
        width: double.infinity,
        height: gridHeight,
        color: Appcolors.mintGreen,
        child: Padding(
          padding: const EdgeInsets.all(5.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const SizedBox(
                    width: 5,
                  ),
                  Text(
                    "Sub Categories",
                    style: const TextStyle(
                      color: Appcolors.black,
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                    textScaler: TextScaler.linear(
                      MediaQuery.of(context).textScaler.scale(1.0),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                padding: const EdgeInsets.all(5),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: columns,
                  childAspectRatio: 0.85,
                ),
                itemCount: controller.subCategorywithCategoryList.length,
                itemBuilder: (context, i) {
                  var subCategory = controller.subCategorywithCategoryList[i];

                  return GestureDetector(
                    onTap: () {},
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Container(
                          width: ResponsiveInfo.isMobile(context) ? 50 : 70,
                          height: ResponsiveInfo.isMobile(context) ? 50 : 70,
                          decoration: BoxDecoration(
                            border: Border.all(
                                color: Appcolors.forestGreen, width: 2),
                            shape: BoxShape.circle,
                          ),
                          child: ClipOval(
                            child: subCategory.image != null &&
                                    subCategory.image!.isNotEmpty
                                ? Image.network(
                                    Uri.tryParse(subCategory.image!)
                                                ?.isAbsolute ==
                                            true
                                        ? subCategory.image!
                                        : Uri.parse(subCategory.image!
                                                .replaceFirst(
                                                    RegExp(r'^/+'), ""))
                                            .toString(),
                                    width: double.infinity,
                                    height: double.infinity,
                                    fit: BoxFit.cover,
                                    loadingBuilder:
                                        (context, child, loadingProgress) {
                                      if (loadingProgress == null) {
                                        return child;
                                      } else {
                                        return const Center(
                                            child: CircularProgressIndicator());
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
                        const SizedBox(height: 5),
                        Expanded(
                          child: Text(
                            subCategory.name,
                            maxLines: 2,
                            overflow: TextOverflow.visible,
                            softWrap: true,
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                            textAlign: TextAlign.center,
                            textScaler: TextScaler.linear(
                              MediaQuery.of(context).textScaler.scale(1.0),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      );
    });
  }
}
