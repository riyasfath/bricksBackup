import 'package:bricksnmix/Controller/HomeCategoryController.dart';
import 'package:bricksnmix/Screens/category/CategoryDetails/Category/CategoryDetailsMain.dart';
import 'package:bricksnmix/designs/ResponsiveInfo.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CategorySection extends StatelessWidget {
  final HomeCategoryController homeCategoryController =
      Get.put(HomeCategoryController());
  CategorySection({super.key});
  @override
  Widget build(BuildContext context) {
    var screenSize = MediaQuery.of(context).size;
    var height = screenSize.height;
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

      const int columns = 4;
      int rows = (homeCategoryController.categories.length <= columns) ? 1 : 2;

      return SizedBox(
        width: double.infinity,
        // color: const Color.fromARGB(255, 239, 249, 255),
        child: Padding(
          padding: const EdgeInsets.all(6.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Categories".tr,
                style: const TextStyle(
                  color: Appcolors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                ),
                textScaler: TextScaler.linear(
                  MediaQuery.of(context).textScaler.scale(1.0),
                ),
              ),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    for (int i = 0;
                        i <
                            (homeCategoryController.categories.length /
                                    (rows * columns))
                                .ceil();
                        i++)
                      Column(
                        children: [
                          for (int row = 0; row < rows; row++)
                            SizedBox(
                              height:
                                  ResponsiveInfo.isMobile(context) ? 125 : 120,
                              width: MediaQuery.of(context).size.width,
                              child: GridView.builder(
                                padding: EdgeInsets.zero,
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                gridDelegate:
                                    const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: columns,
                                  childAspectRatio: 0.40,
                                  mainAxisSpacing: 1,
                                  crossAxisSpacing: 2,
                                ),
                                itemCount: columns,
                                itemBuilder: (context, index) {
                                  int categoryIndex = i * columns * rows +
                                      row * columns +
                                      index;
                                  if (categoryIndex <
                                      homeCategoryController
                                          .categories.length) {
                                    var category = homeCategoryController
                                        .categories[categoryIndex];

                                    return InkWell(
                                      onTap: () {
                                        homeCategoryController
                                            .fetchCategories();
                                        homeCategoryController
                                            .selectedIndex(categoryIndex);

                                        homeCategoryController
                                            .fetchSubCategoriesWithCategory(
                                                category.id);
                                        homeCategoryController
                                            .getProductsUsingCategoryId(
                                                category.id);

                                        Get.to(() => CategoryDetailsMain(
                                            categoryId: category.id));
                                      },
                                      child: SizedBox(
                                        height: ResponsiveInfo.isMobile(context)
                                            ? 90
                                            : 120,
                                        child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          children: [
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: Stack(
                                                alignment: Alignment.center,
                                                children: [
                                                  // Outer Circle
                                                  Container(
                                                    width: (ResponsiveInfo
                                                                .isMobile(
                                                                    context)
                                                            ? 70
                                                            : 70) +
                                                        10,
                                                    height: (ResponsiveInfo
                                                                .isMobile(
                                                                    context)
                                                            ? 70
                                                            : 70) +
                                                        10,
                                                    decoration: BoxDecoration(
                                                      shape: BoxShape.circle,
                                                      border: Border.all(
                                                        color: Appcolors
                                                            .forestGreen,
                                                        width: 2.5,
                                                      ),
                                                    ),
                                                  ),

                                                  // Inner Circle (Existing Code)
                                                  Container(
                                                    width:
                                                        ResponsiveInfo.isMobile(
                                                                context)
                                                            ? 70
                                                            : 70,
                                                    height:
                                                        ResponsiveInfo.isMobile(
                                                                context)
                                                            ? 70
                                                            : 70,
                                                    decoration: BoxDecoration(
                                                      border: Border.all(
                                                        color: Appcolors.grey,
                                                        width: 1.5,
                                                      ),
                                                      shape: BoxShape.circle,
                                                    ),
                                                    child: Center(
                                                      child: category.image !=
                                                                  null &&
                                                              category.image!
                                                                  .isNotEmpty
                                                          ? ClipOval(
                                                              // Changed ClipRRect to ClipOval for circular effect
                                                              child:
                                                                  Image.network(
                                                                Uri.tryParse(category.image!)
                                                                            ?.isAbsolute ==
                                                                        true
                                                                    ? category
                                                                        .image!
                                                                    : Uri.parse(category.image!.replaceFirst(
                                                                            RegExp(r'^/+'),
                                                                            ""))
                                                                        .toString(),
                                                                fit: BoxFit
                                                                    .cover,
                                                                width: double
                                                                    .infinity,
                                                                height: double
                                                                    .infinity,
                                                                loadingBuilder:
                                                                    (context,
                                                                        child,
                                                                        loadingProgress) {
                                                                  if (loadingProgress ==
                                                                      null) {
                                                                    return child;
                                                                  } else {
                                                                    return const Center(
                                                                      child:
                                                                          CircularProgressIndicator(),
                                                                    );
                                                                  }
                                                                },
                                                                errorBuilder:
                                                                    (context,
                                                                        error,
                                                                        stackTrace) {
                                                                  return Image
                                                                      .asset(
                                                                    Assets
                                                                        .noImageAvailable,
                                                                    fit: BoxFit
                                                                        .cover,
                                                                  );
                                                                },
                                                              ),
                                                            )
                                                          : Image.asset(
                                                              Assets
                                                                  .noImageAvailable,
                                                              fit: BoxFit.cover,
                                                            ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            Text(
                                              category.name,
                                              maxLines: 2,
                                              overflow: TextOverflow.visible,
                                              softWrap: true,
                                              style: const TextStyle(
                                                fontSize: 10,
                                                fontWeight: FontWeight.w600,
                                              ),
                                              textAlign: TextAlign.center,
                                              textScaler: TextScaler.linear(
                                                MediaQuery.of(context)
                                                    .textScaler
                                                    .scale(1.0),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    );
                                  } else {
                                    return Container();
                                  }
                                },
                              ),
                            ),
                        ],
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    });
  }
}
