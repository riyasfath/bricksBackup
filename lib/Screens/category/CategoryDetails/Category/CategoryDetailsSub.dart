import 'package:bricksnmix/Controller/HomeCategoryController.dart';
import 'package:bricksnmix/Screens/shopping_page/shopping_page.dart';
import 'package:bricksnmix/designs/ResponsiveInfo.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:bricksnmix/utils/config.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CategoryDetailsSub extends StatelessWidget {
  const CategoryDetailsSub({super.key});

  @override
  Widget build(BuildContext context) {
    final HomeCategoryController controller = Get.put(HomeCategoryController());
    String SERVER_URL = ApiConfig.baseUrl;
    return Obx(() {
      if (controller.isSubcategoryWithCategoryLoading.isTrue) {
        return const Center(child: CircularProgressIndicator());
      }

      if (controller.subCategorywithCategoryList.isEmpty) {
        return const Center(
          child: Text('No Subcategories Available in the Category'),
        );
      }

      const int columns = 4;
      double gridHeight =
          (controller.subCategorywithCategoryList.length / columns).ceil() *
              180;

      return Container(
        width: double.infinity,
        height: gridHeight,
        color: Appcolors.pureWhite,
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
                  var category = controller.subCategorywithCategoryList[i];

                  return GestureDetector(
                    onTap: () {
                      controller.getSingleSubCategory(category.id);
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const ShoppingPage(),
                        ),
                      );
                    },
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
                            child: category.image != null &&
                                    category.image!.isNotEmpty
                                ? Builder(
                                    builder: (context) {
                                      final rawImageUrl = category.image!;
                                      final parsedUrl =
                                          Uri.tryParse(rawImageUrl);

                                      // Check if the URL is absolute, otherwise prepend SERVER_URL
                                      final fixedUrl = parsedUrl?.isAbsolute ==
                                              true
                                          ? rawImageUrl
                                          : '$SERVER_URL/${rawImageUrl.replaceFirst(RegExp(r'^/+'), '')}';

                                      print('Raw Image URL: $rawImageUrl');
                                      print(
                                          'Is Absolute URL: ${parsedUrl?.isAbsolute}');
                                      print('Final Image URL: $fixedUrl');

                                      return Image.network(
                                        fixedUrl,
                                        width: double.infinity,
                                        height: double.infinity,
                                        fit: BoxFit.cover,
                                        loadingBuilder:
                                            (context, child, loadingProgress) {
                                          if (loadingProgress == null) {
                                            return child;
                                          } else {
                                            return const Center(
                                                child:
                                                    CircularProgressIndicator());
                                          }
                                        },
                                        errorBuilder:
                                            (context, error, stackTrace) {
                                          print('Error loading image: $error');
                                          return Image.asset(
                                            Assets.noImageAvailable,
                                            fit: BoxFit.cover,
                                          );
                                        },
                                      );
                                    },
                                  )
                                : Image.asset(
                                    Assets.noImageAvailable,
                                    fit: BoxFit.cover,
                                  ),
                          ),
                          // ClipOval(
                          //   child: category.image != null &&
                          //           category.image!.isNotEmpty
                          //       ? Image.network(
                          //           Uri.tryParse(category.image!)?.isAbsolute ==
                          //                   true
                          //               ? category.image!
                          //               : Uri.parse(category.image!
                          //                       .replaceFirst(
                          //                           RegExp(r'^/+'), ""))
                          //                   .toString(),
                          //           width: double.infinity,
                          //           height: double.infinity,
                          //           fit: BoxFit.cover,
                          //           loadingBuilder:
                          //               (context, child, loadingProgress) {
                          //             if (loadingProgress == null) {
                          //               return child;
                          //             } else {
                          //               return const Center(
                          //                   child: CircularProgressIndicator());
                          //             }
                          //           },
                          //           errorBuilder: (context, error, stackTrace) {
                          //             return Image.asset(
                          //               Assets.noImageAvailable,
                          //               fit: BoxFit.cover,
                          //             );
                          //           },
                          //         )
                          //       : Image.asset(
                          //           Assets.noImageAvailable,
                          //           fit: BoxFit.cover,
                          //         ),
                          // ),
                        ),
                        const SizedBox(height: 5),
                        Expanded(
                          child: Text(
                            category.name,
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
