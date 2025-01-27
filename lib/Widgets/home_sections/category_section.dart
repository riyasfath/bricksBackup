import 'package:bricksnmix/Controller/HomeCategoryController.dart';
import 'package:bricksnmix/Screens/shopping_page/shopping_page.dart';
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

      const int columns = 5;
      int rows = (homeCategoryController.categories.length <= columns) ? 1 : 2;

      return SizedBox(
        width: double.infinity,
        // color: const Color.fromARGB(255, 239, 249, 255),
        child: Padding(
          padding: const EdgeInsets.all(5.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Categories",
                style: const TextStyle(
                  color: Appcolors.black,
                  fontWeight: FontWeight.w600,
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
                              height: height * 0.135,
                              width: MediaQuery.of(context).size.width,
                              child: GridView.builder(
                                // padding: EdgeInsets.zero,
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 5),
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                gridDelegate:
                                    const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: columns,
                                  childAspectRatio: 0.85,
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
                                    // String? imageUrl = category.image;

                                    return GestureDetector(
                                      onTap: () {
                                        homeCategoryController
                                            .getSingleCategory(category.id);
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) =>
                                                const ShoppingPage(),
                                          ),
                                        );
                                      },
                                      child: SizedBox(
                                        height: height * 0.01,
                                        child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          children: [
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(8.0),
                                              child: Container(
                                                width: ResponsiveInfo.isMobile(
                                                        context)
                                                    ? 50
                                                    : 70,
                                                height: ResponsiveInfo.isMobile(
                                                        context)
                                                    ? 60
                                                    : 70,
                                                decoration: BoxDecoration(
                                                  border: Border.all(
                                                    color: Appcolors.grey,
                                                    width: 1.5,
                                                  ),
                                                  shape: BoxShape.circle,
                                                ),
                                                child: Center(
                                                  child: homeCategoryController
                                                                  .categories[
                                                                      index]
                                                                  .image !=
                                                              null &&
                                                          homeCategoryController
                                                              .categories[index]
                                                              .image!
                                                              .isNotEmpty
                                                      ? ClipRRect(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(8),
                                                          child: Image.network(
                                                            Uri.tryParse(homeCategoryController
                                                                            .categories[
                                                                                index]
                                                                            .image!)
                                                                        ?.isAbsolute ==
                                                                    true
                                                                ? homeCategoryController
                                                                    .categories[
                                                                        index]
                                                                    .image!
                                                                : Uri.parse(homeCategoryController
                                                                        .categories[
                                                                            index]
                                                                        .image!
                                                                        .replaceFirst(
                                                                            RegExp(r'^/+'),
                                                                            ""))
                                                                    .toString(),
                                                            fit: BoxFit.contain,
                                                            loadingBuilder:
                                                                (context, child,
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
                                                                (context, error,
                                                                    stackTrace) {
                                                              return Image
                                                                  .asset(
                                                                Assets
                                                                    .noImageAvailable,
                                                                fit: BoxFit
                                                                    .contain,
                                                              );
                                                            },
                                                          ),
                                                        )
                                                      : Image.asset(
                                                          Assets
                                                              .noImageAvailable,
                                                          fit: BoxFit.contain,
                                                        ),
                                                ),
                                              ),
                                            ),
                                            Text(
                                              category.name.length > 7
                                                  ? '${category.name.substring(0, 7)}..'
                                                  : category.name,
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              style: const TextStyle(
                                                fontSize: 10,
                                                fontWeight: FontWeight.bold,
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
