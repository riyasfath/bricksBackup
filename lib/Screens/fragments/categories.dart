import 'package:bricksnmix/Screens/category/CategoryMain/CategoriesPage.dart';
import 'package:bricksnmix/Screens/category/CategoryMain/FastMovingPage.dart';
import 'package:bricksnmix/Screens/category/CategoryMain/SubCategoriesPage.dart';
import 'package:bricksnmix/Screens/search/category_search_page.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key});

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  @override
  Widget build(BuildContext context) {
    var screenSize = MediaQuery.of(context).size;
    var width = screenSize.width;
    var height = screenSize.height;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Categories'.tr,
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.all(6.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: width * 0.85,
                      height: height * 0.05,
                      child: TextFormField(
                        decoration: InputDecoration(
                          hintText: 'Search'.tr,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(9.0),
                            borderSide: const BorderSide(
                              color: Appcolors.grey,
                              width: 1,
                            ),
                          ),
                          filled: true,
                          fillColor: Appcolors.pureWhite,
                          suffixIcon: const Icon(Icons.search),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8.0),
                            borderSide: const BorderSide(
                              color: Appcolors.grey,
                              style: BorderStyle.solid,
                              width: 1,
                            ),
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                            vertical: 10.0,
                            horizontal: 10.0,
                          ),
                        ),
                        onTap: () {
                          Get.to(() => const CategorySearchPage());
                        },
                      ),
                    ),
                    const SizedBox(width: 8),
                  ],
                ),
              ),
              SizedBox(
                height: height * 0.01,
              ),
              CategorySectionItems(),
              CategorySubcategory(),
              SizedBox(
                height: height * 0.01,
              ),
              const CategoryFastMoving(),
            ],
          ),
        ),
      ),
    );
  }
}
