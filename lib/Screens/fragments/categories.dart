import 'package:bricksnmix/Controller/HomeCategoryController.dart';
import 'package:bricksnmix/Screens/search/category_search_page.dart';
import 'package:bricksnmix/Screens/shopping_page.dart';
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
        backgroundColor: Appcolors.white,
        title: const Text(
          'Categories',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        centerTitle: false,
      ),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          children: [
            const SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  SizedBox(
                      // width: 320,
                      width: width * 0.76,
                      child: TextFormField(
                        decoration: InputDecoration(
                          hintText: 'Search',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8.0),
                            borderSide: const BorderSide(
                              color: Appcolors
                                  .grey, // Grey border color when not focused
                              width: 1.5, // Border width when not focused
                            ),
                          ),
                          filled: true,
                          fillColor: Appcolors.filltextfield,
                          suffixIcon: const Icon(Icons.search),
                          // Border when the TextFormField is tapped/focused
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8.0),
                            borderSide: const BorderSide(
                              color: Appcolors.grey,
                              style: BorderStyle.solid,
                              width: 1.0,
                            ),
                          ),
                        ),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) =>
                                    const CategorySearchPage()),
                          );
                        },
                      )),
                  const SizedBox(width: 10),
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: Appcolors.filltextfield,
                    ),
                    // width: 40,
                    // height: 40,
                    width: width * 0.1,
                    height: height * 0.05,
                    child: const Icon(Icons.sort),
                  )
                ],
              ),
            ),
            // SizedBox(
            //   height: ResponsiveInfo.isMobile(context) ? 100 : 130,
            //   child: PageView(
            //     children: const [
            //       AdvertisementCard(),
            //       // Add more AdvertisementCard() widgets if needed
            //     ],
            //   ),
            // ),
            // SizedBox(height: ResponsiveInfo.isMobile(context) ? 10 : 15),
            // const TabBarSection(),
            Expanded(
              child: CategoryList(width: width, height: height), //category
            ),
          ],
        ),
      ),
    );
  }
}

// class AdvertisementCard extends StatelessWidget {
//   const AdvertisementCard({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: EdgeInsets.symmetric(
//         horizontal: ResponsiveInfo.isMobile(context) ? 18 : 20,
//       ),
//       padding: const EdgeInsets.all(10), // Apply padding of 10
//       decoration: BoxDecoration(
//         //color: Appcolors.pinkcontainer,
//         borderRadius: BorderRadius.circular(8),
//       ),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//         children: [
//           Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 'TMT Steel Bars',
//                 style: TextStyle(
//                   color: Appcolors.black,
//                   fontSize: ResponsiveInfo.isMobile(context) ? 16 : 19,
//                 ),
//               ),
//               Text(
//                 'Fe 550 Grade',
//                 style: TextStyle(
//                   color: Appcolors.textGrey,
//                   fontSize: ResponsiveInfo.isMobile(context) ? 12 : 14,
//                 ),
//               ),
//               Text(
//                 'Starting from',
//                 style: TextStyle(
//                   color: Appcolors.pinktext,
//                   fontSize: ResponsiveInfo.isMobile(context) ? 12 : 13,
//                 ),
//               ),
//               Text(
//                 '\$6.70',
//                 style: TextStyle(
//                   color: Appcolors.black,
//                   fontSize: ResponsiveInfo.isMobile(context) ? 16 : 19,
//                   fontWeight: FontWeight.w800,
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(width: 10),
//           Image.asset(
//             Assets.homecategoryMetalimage,
//             height: ResponsiveInfo.isMobile(context) ? 60 : 80,
//             width: ResponsiveInfo.isMobile(context) ? 100 : 130,
//           ),
//         ],
//       ),
//     );
//   }
// }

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
//Category
// class CategoryList extends StatelessWidget {
//   final List<String> categories = [
//     'Thermal Insulated Concrete Blocks',
//     'Light Weight Blocks',
//     'Solid Blocks Normal Weight',
//     'Interlocks & Pavings',
//     'Kerbstone & Heelkerb & Wheel Stoppers',
//     'Red Clay Blocks',
//     'Hollow Blocks',
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return ListView.builder(
//       itemCount: categories.length,
//       itemBuilder: (context, index) {
//         return Padding(
//           padding:
//               const EdgeInsets.all(10), // Apply padding of 10 to each list item
//           child: Container(
//             decoration: BoxDecoration(
//               borderRadius: BorderRadius.circular(10),
//               border: Border.all(color: Appcolors.grey),
//             ),
//             child: ListTile(
//               title: Text(categories[index]),
//               trailing: const Icon(Icons.arrow_forward_ios),
//               onTap: () {
//                 // Handle category tap
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(builder: (context) => ShoppingPage()),
//                 );
//               },
//             ),
//           ),
//         );
//       },
//     );
//   }
// }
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
