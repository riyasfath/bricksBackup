import 'package:bricksnmix/Controller/HomeCategoryController.dart';
import 'package:bricksnmix/Controller/home_controller/OfferProductController.dart';
import 'package:bricksnmix/Screens/shopping_page/shopping_page.dart';
import 'package:bricksnmix/designs/ResponsiveInfo.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:bricksnmix/utils/config.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SubCategoryRow extends StatelessWidget {
  const SubCategoryRow({super.key});

  @override
  Widget build(BuildContext context) {
    String SERVER_URL = ApiConfig.baseUrl;
    OfferProductController todaySpecialOfferController =
        Get.put(OfferProductController());

    return Container(
      width: double.infinity,
      // height: MediaQuery.of(context).size.width / 1.80,
      color: const Color.fromARGB(255, 245, 245, 245),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          children: [
            Row(
              children: [
                Text(
                  "Sub Categories",
                  maxLines: 1,
                  style: TextStyle(
                    fontSize: ResponsiveInfo.isMobile(context) ? 17 : 20,
                    fontWeight: FontWeight.bold,
                    color: Appcolors.black,
                  ),
                  textAlign: TextAlign.center,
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
                            height: 90,
                            child: ListView.builder(
                              controller:
                                  todaySpecialOfferController.scrollController,
                              scrollDirection: Axis.horizontal,
                              padding: EdgeInsets.fromLTRB(
                                ResponsiveInfo.isMobile(context) ? 10 : 15,
                                0,
                                ResponsiveInfo.isMobile(context) ? 10 : 15,
                                0,
                              ),
                              itemCount:
                                  controller.subCategorywithCategoryList.length,
                              itemBuilder: (context, i) {
                                var subcategory =
                                    controller.subCategorywithCategoryList[i];
                                return GestureDetector(
                                  onTap: () {
                                    controller.getProductsUsingSubcategoryId(
                                        subcategory.id);
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            const ShoppingPage(),
                                      ),
                                    );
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
                                          padding: const EdgeInsets.all(8.0),
                                          child: Container(
                                            width:
                                                ResponsiveInfo.isMobile(context)
                                                    ? 50
                                                    : 70,
                                            height:
                                                ResponsiveInfo.isMobile(context)
                                                    ? 50
                                                    : 70,
                                            decoration: const BoxDecoration(
                                              shape: BoxShape.circle,
                                              gradient: LinearGradient(colors: [
                                                Appcolors.pureWhite,
                                                Appcolors.pureWhite,
                                              ]),
                                            ),
                                            child: Center(
                                              child: ClipOval(
                                                child: subcategory.image !=
                                                            null &&
                                                        subcategory
                                                            .image!.isNotEmpty
                                                    ? Image.network(
                                                        "$SERVER_URL${subcategory.image}",
                                                        height: 37,
                                                        width: 37,
                                                        fit: BoxFit.fill,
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
                                                            height: 37,
                                                            width: 37,
                                                            fit: BoxFit.fill,
                                                          );
                                                        },
                                                      )
                                                    : Image.asset(
                                                        Assets.noImageAvailable,
                                                        height: 37,
                                                        width: 37,
                                                        fit: BoxFit.fill,
                                                      ),
                                              ),
                                            ),
                                          ),
                                        ),
                                        Text(
                                          subcategory.name.length > 7
                                              ? '${subcategory.name.substring(0, 7)}..'
                                              : subcategory.name,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(
                                            fontSize:
                                                ResponsiveInfo.isMobile(context)
                                                    ? 10
                                                    : 13,
                                            fontWeight: FontWeight.bold,
                                          ),
                                          textAlign: TextAlign.center,
                                        ),
                                      ],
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
