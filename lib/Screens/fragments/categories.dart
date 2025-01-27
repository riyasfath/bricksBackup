import 'package:bricksnmix/Screens/category/1_category_categories.dart';
import 'package:bricksnmix/Screens/category/3_category_productgrid.dart';
import 'package:bricksnmix/Screens/category/4_category_fast_moving.dart';
import 'package:bricksnmix/Screens/category/2_sub_categorySection.dart';
import 'package:bricksnmix/Screens/search/category_search_page.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:flutter/material.dart';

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
        backgroundColor: Appcolors.pureWhite,
        title: const Text(
          'Categories',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        // leading: IconButton(
        //   onPressed: () {
        //     Navigator.pop(context);
        //   },
        //   icon: const Icon(Icons.arrow_back, color: Colors.black),
        // ),
      ),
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
                      width: width * 0.90,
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
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const CategorySearchPage(),
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(width: 8),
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
                    // ),
                  ],
                ),
              ),

              CategorySectionItems(),
              const CategorySubcategory(),
              const CategoryProductGridSection(),
              const CategoryFastMoving(),
              // GetBuilder(
              //     init: BannerController(),
              //     builder: (controller) {
              //       return Obx(
              //         () => controller.isCategoryBannerLoading.isTrue
              //             ? const SizedBox(
              //                 height: 130,
              //                 width: double.infinity,
              //                 child: Center(
              //                   child: CircularProgressIndicator(
              //                     color: Appcolors.circularprogressindicator,
              //                   ),
              //                 ),
              //               )
              //             : AdvertisementCard(
              //                 productList: controller.categoryBannerList,
              //               ),
              //       );
              //     }),
              // SizedBox(height: height * 0.01),
              // Expanded(
              //   child: CategoryList(width: width, height: height),
              // ),
            ],
          ),
        ),
      ),
    );
  }
}


// class TabBarSection extends StatelessWidget {
//   const TabBarSection({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return DefaultTabController(
//       length: 3,
//       child: Expanded(
//         child: Padding(
//           padding:
//               const EdgeInsets.all(10), // Apply padding of 10 to TabBar section
//           child: Column(
//             children: [
//               const TabBar(
//                 labelColor: Appcolors.tabbarblue,
//                 unselectedLabelColor: Appcolors.grey,
//                 tabs: [
//                   Tab(text: 'Masonry'),
//                   Tab(text: 'Concrete Ready'),
//                   Tab(text: 'Plaster & Mortar'),
//                 ],
//               ),
//               Expanded(
//                 child: TabBarView(
//                   children: [
//                     //CategoryList(),
//                     Container(), // Placeholder for Concrete Ready tab
//                     Container(), // Placeholder for Plaster & Mortar tab
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }