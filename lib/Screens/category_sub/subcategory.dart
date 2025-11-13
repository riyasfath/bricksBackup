import 'package:bricksnmix/Screens/category_sub/sub_fastmoving.dart';
import 'package:bricksnmix/Screens/category_sub/subcategory_row.dart';
import 'package:bricksnmix/Screens/category_sub/subcategroy_list.dart';
import 'package:bricksnmix/Screens/search/category_search_page.dart';
import 'package:bricksnmix/designs/ResponsiveInfo.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:flutter/material.dart';

class SubCategoriesScreen extends StatefulWidget {
  final String categoryName;
  const SubCategoriesScreen({
    super.key,
    required this.categoryName,
  });

  @override
  State<SubCategoriesScreen> createState() => _SubCategoriesScreenState();
}

class _SubCategoriesScreenState extends State<SubCategoriesScreen> {
  @override
  Widget build(BuildContext context) {
    var screenSize = MediaQuery.of(context).size;
    var width = screenSize.width;
    var height = screenSize.height;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Appcolors.pureWhite,
        title: Text(
          widget.categoryName,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(10.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    SizedBox(
                      // width: width * 0.76,
                      // height: height * 0.05,
                      width: width * 0.88,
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
                            vertical: 8.0,
                            horizontal: 10.0,
                          ),
                        ),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const CategorySearchPage(),
                            ),
                          );
                        },
                      ),
                    ),
                    // const SizedBox(width: 8),
                    // Container(
                    //   decoration: BoxDecoration(
                    //     borderRadius: BorderRadius.circular(10),
                    //     border: Border.all(
                    //       color: Appcolors.grey,
                    //       width: 1,
                    //     ),
                    //     color: Appcolors.pureWhite,
                    //   ),
                    //   width: width * 0.10,
                    //   height: height * 0.047,
                    //   child: Image.asset("assets/filtericon.png"),
                    //),
                  ],
                ),
              ),
              const Padding(
                padding: EdgeInsets.all(8.0),
                child: SubCategoryRow(),
              ),
              const ProductGridSection(),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Align(
                  alignment: Alignment.topLeft,
                  child: Text(
                    "Fast Moving Items",
                    maxLines: 1,
                    style: TextStyle(
                      fontSize: ResponsiveInfo.isMobile(context) ? 17 : 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                ),
              ),
              const FastMovingItems(),
            ],
          ),
        ),
      ),
    );
  }
}
