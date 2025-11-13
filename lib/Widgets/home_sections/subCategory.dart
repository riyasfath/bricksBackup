import 'package:bricksnmix/Controller/HomeCategoryController.dart';
import 'package:bricksnmix/Controller/home_controller/OfferProductController.dart';
import 'package:bricksnmix/Screens/category/CategoryDetails/SubCategory/SubcategoryDetailsMain.dart';
import 'package:bricksnmix/Screens/shopping_page/shopping_page.dart';
import 'package:bricksnmix/designs/ResponsiveInfo.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SubCategorySection extends StatelessWidget {
  const SubCategorySection({super.key});

  @override
  Widget build(BuildContext context) {
    OfferProductController todaySpecialOfferController =
        Get.put(OfferProductController());

    return Container(
      color: Appcolors.mintGreen,
      width: double.infinity,
      child: Padding(
        padding: const EdgeInsets.all(5.0),
        child: Column(
          children: [
            const SizedBox(
              height: 5,
            ),
            Row(
              children: [
                const SizedBox(
                  width: 5,
                ),
                Text(
                  "Sub Categories".tr,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Appcolors.black,
                  ),
                  textAlign: TextAlign.center,
                  textScaler: TextScaler.linear(
                    MediaQuery.of(context).textScaler.scale(1.0),
                  ),
                ),
              ],
            ),
            GetBuilder<HomeCategoryController>(
              init: HomeCategoryController(),
              builder: (controller) {
                return Obx(
                  () => controller.subCategoryLoading.isTrue
                      ? const SizedBox(
                          height: 200,
                          child: Center(child: CircularProgressIndicator()),
                        )
                      : MediaQuery.removePadding(
                          context: context,
                          removeBottom: false,
                          removeLeft: false,
                          removeRight: false,
                          removeTop: false,
                          child: SizedBox(
                            width: double.infinity,
                            height:
                                ResponsiveInfo.isMobile(context) ? 120 : 150,
                            child: ListView.builder(
                              controller:
                                  todaySpecialOfferController.scrollController,
                              scrollDirection: Axis.horizontal,
                              padding: EdgeInsets.symmetric(
                                horizontal:
                                    ResponsiveInfo.isMobile(context) ? 10 : 15,
                              ),
                              itemCount: controller.subCategoriesList.length,
                              itemBuilder: (context, i) {
                                var category = controller.subCategoriesList[i];
                                return GestureDetector(
                                  onTap: () {
                                    controller
                                        .getSingleSubCategory(category.id);
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            const ShoppingPage(),
                                      ),
                                    );
                                    controller.fetchSubCategories();
                                    controller.selectedSubCatIndex(i);
                                    controller.getProductsUsingSubcategoryId(
                                        category.id);
                                    Get.to(() => SubcategoryDetailsMain(
                                        subcategoryId: category.id));
                                  },
                                  child: Padding(
                                    padding: const EdgeInsets.only(right: 10.0),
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
                                            padding: const EdgeInsets.all(8.0),
                                            child: Container(
                                              width: ResponsiveInfo.isMobile(
                                                      context)
                                                  ? 55
                                                  : 80,
                                              height: ResponsiveInfo.isMobile(
                                                      context)
                                                  ? 55
                                                  : 80,
                                              decoration: BoxDecoration(
                                                shape: BoxShape.circle,
                                                border: Border.all(
                                                  color: Appcolors.forestGreen,
                                                  width: 2.0,
                                                ),
                                              ),
                                              child: ClipOval(
                                                child: controller
                                                                .subCategoriesList[
                                                                    i]
                                                                .image !=
                                                            null &&
                                                        controller
                                                            .subCategoriesList[
                                                                i]
                                                            .image!
                                                            .isNotEmpty
                                                    ? Image.network(
                                                        Uri.tryParse(controller
                                                                        .subCategoriesList[
                                                                            i]
                                                                        .image!)
                                                                    ?.isAbsolute ==
                                                                true
                                                            ? controller
                                                                .subCategoriesList[
                                                                    i]
                                                                .image!
                                                            : Uri.parse(controller
                                                                    .subCategoriesList[
                                                                        i]
                                                                    .image!
                                                                    .replaceFirst(
                                                                        RegExp(
                                                                            r'^/+'),
                                                                        ""))
                                                                .toString(),
                                                        width: double.infinity,
                                                        height: double.infinity,
                                                        fit: BoxFit.cover,
                                                        loadingBuilder: (context,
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
                                                        errorBuilder: (context,
                                                            error, stackTrace) {
                                                          return Image.asset(
                                                            Assets
                                                                .noImageAvailable,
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
                                          ),
                                          const SizedBox(height: 3),
                                          SizedBox(
                                            width: 70,
                                            child: Text(
                                              category.name,
                                              maxLines: 2,
                                              overflow: TextOverflow.ellipsis,
                                              style: TextStyle(
                                                fontSize:
                                                    ResponsiveInfo.isMobile(
                                                            context)
                                                        ? 10
                                                        : 13,
                                                fontWeight: FontWeight.w600,
                                              ),
                                              textAlign: TextAlign.center,
                                              textScaler: TextScaler.linear(
                                                MediaQuery.of(context)
                                                    .textScaler
                                                    .scale(1.0),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
