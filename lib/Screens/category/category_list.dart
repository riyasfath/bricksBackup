import 'package:bricksnmix/Controller/HomeCategoryController.dart';
import 'package:bricksnmix/Screens/shopping_page.dart';
import 'package:bricksnmix/generated/appColors.dart';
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
      return ListView.builder(
        itemCount: homeCategoryController.categories.length,
        itemBuilder: (context, index) {
          var category = homeCategoryController.categories[index];
          return Padding(
            padding: const EdgeInsets.all(10),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Appcolors.white),
              ),
              child: ListTile(
                title: Text(category.name),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () {
                  homeCategoryController.getSingleCategory(category.id);

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ShoppingPage(),
                    ),
                  );
                },
              ),
            ),
          );
        },
      );
    });
  }
}
