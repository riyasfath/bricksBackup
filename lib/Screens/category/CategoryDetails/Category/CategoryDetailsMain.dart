import 'package:bricksnmix/Screens/category/CategoryDetails/Category/CategoryDetailsCategory.dart';
import 'package:bricksnmix/Screens/category/CategoryDetails/Category/CategoryDetailsProducts.dart';
import 'package:bricksnmix/Screens/category/CategoryDetails/Category/CategoryDetailsSub.dart';
import 'package:bricksnmix/Screens/search/category_search_page.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CategoryDetailsMain extends StatefulWidget {
  final int categoryId;
  const CategoryDetailsMain({super.key, required this.categoryId});

  @override
  State<CategoryDetailsMain> createState() => _CategoryDetailsMainState();
}

class _CategoryDetailsMainState extends State<CategoryDetailsMain> {
  @override
  Widget build(BuildContext context) {
    var screenSize = MediaQuery.of(context).size;
    var width = screenSize.width;
    var height = screenSize.height;

    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.all(5.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: width * 0.89,
                      height: height * 0.05,
                      child: TextFormField(
                        decoration: InputDecoration(
                          hintText: 'Search',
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
              CategoryDetailsCategory(),
              const CategoryDetailsSub(),
              CategoryDetailsProducts(categoryId: widget.categoryId),
            ],
          ),
        ),
      ),
    );
  }
}
