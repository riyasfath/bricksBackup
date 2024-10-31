import 'package:bricksnmix/Controller/HomeCategoryController.dart';
import 'package:bricksnmix/Screens/shopping_page.dart';
import 'package:bricksnmix/designs/ResponsiveInfo.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:bricksnmix/utils/config.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CategorySection extends StatelessWidget {
  final HomeCategoryController homeCategoryController =
      Get.put(HomeCategoryController());
  CategorySection({super.key});
  @override
  Widget build(BuildContext context) {
    String SERVER_URL = ApiConfig.baseUrl;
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

      const int columns = 5;
      // const int rows = 2;
      int rows = (homeCategoryController.categories.length <= columns) ? 1 : 2;

      return SingleChildScrollView(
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
                      height: ResponsiveInfo.isMobile(context)
                          ? 90
                          : 150, // Set height for each row
                      width: MediaQuery.of(context).size.width,
                      child: GridView.builder(
                        padding: EdgeInsets.zero,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: columns,
                          childAspectRatio: 0.85,
                        ),
                        itemCount: columns,
                        itemBuilder: (context, index) {
                          int categoryIndex =
                              i * columns * rows + row * columns + index;
                          if (categoryIndex <
                              homeCategoryController.categories.length) {
                            var category = homeCategoryController
                                .categories[categoryIndex];
                            // String? imageUrl = category.image;

                            return GestureDetector(
                              onTap: () {
                                homeCategoryController
                                    .getSingleCategory(category.id);
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => const ShoppingPage(),
                                  ),
                                );
                              },
                              child: SizedBox(
                                height:
                                    ResponsiveInfo.isMobile(context) ? 90 : 120,
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    // Container(
                                    //   width: ResponsiveInfo.isMobile(context)
                                    //       ? 50
                                    //       : 70,
                                    //   height: ResponsiveInfo.isMobile(context)
                                    //       ? 50
                                    //       : 70,
                                    //   decoration: const BoxDecoration(
                                    //     shape: BoxShape.circle,
                                    //     gradient: LinearGradient(colors: [
                                    //       Color.fromARGB(255, 51, 180, 141),
                                    //       Color.fromARGB(255, 63, 237, 71),
                                    //     ]),
                                    //   ),
                                    //   child: Center(
                                    //     child: category.image != null &&
                                    //             Uri.tryParse(category.image!)
                                    //                     ?.isAbsolute ==
                                    //                 false
                                    //         ? Image.network(
                                    //             '$SERVER_URL${category.image}',
                                    //             width: ResponsiveInfo.isMobile(
                                    //                     context)
                                    //                 ? 30
                                    //                 : 40,
                                    //             height: ResponsiveInfo.isMobile(
                                    //                     context)
                                    //                 ? 30
                                    //                 : 40,
                                    //             fit: BoxFit.cover,
                                    //             errorBuilder: (context, error,
                                    //                     stackTrace) =>
                                    //                 Image.asset(Assets
                                    //                     .noImageAvailable),
                                    //           )
                                    //         : Image.asset(
                                    //             Assets.noImageAvailable),
                                    //   ),
                                    // ),

                                    Container(
                                      width: ResponsiveInfo.isMobile(context)
                                          ? 50
                                          : 70,
                                      height: ResponsiveInfo.isMobile(context)
                                          ? 50
                                          : 70,
                                      decoration: const BoxDecoration(
                                        shape: BoxShape.circle,
                                        gradient: LinearGradient(colors: [
                                          Color.fromARGB(255, 51, 180, 141),
                                          Color.fromARGB(255, 63, 237, 71),
                                        ]),
                                      ),
                                      child: Center(
                                        child: ClipOval(
                                          child: category.image != null &&
                                                  Uri.tryParse(category.image!)
                                                          ?.isAbsolute ==
                                                      false
                                              ? Image.network(
                                                  '$SERVER_URL${category.image}',
                                                  width:
                                                      ResponsiveInfo.isMobile(
                                                              context)
                                                          ? 40
                                                          : 50,
                                                  height:
                                                      ResponsiveInfo.isMobile(
                                                              context)
                                                          ? 40
                                                          : 50,
                                                  fit: BoxFit.fill,
                                                  errorBuilder: (context, error,
                                                          stackTrace) =>
                                                      Image.asset(
                                                          Assets
                                                              .noImageAvailable,
                                                          fit: BoxFit.fill),
                                                )
                                              : Image.asset(
                                                  Assets.noImageAvailable,
                                                  width:
                                                      ResponsiveInfo.isMobile(
                                                              context)
                                                          ? 40
                                                          : 40,
                                                  height:
                                                      ResponsiveInfo.isMobile(
                                                              context)
                                                          ? 40
                                                          : 50,
                                                  fit: BoxFit.fill,
                                                ),
                                        ),
                                      ),
                                    ),

                                    const SizedBox(height: 5),
                                    Text(
                                      category.name.length > 7
                                          ? '${category.name.substring(0, 7)}..'
                                          : category.name,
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
                          } else {
                            return Container(); // Empty container if no category exists
                          }
                        },
                      ),
                    ),
                ],
              ),
          ],
        ),
      );
    });
  }
}
