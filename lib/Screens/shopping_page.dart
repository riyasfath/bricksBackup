import 'package:bricksnmix/Controller/HomeCategoryController.dart';
import 'package:bricksnmix/Screens/search/shopping_search_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../Widgets/product_card.dart';
import '../generated/appColors.dart';

class ShoppingPage extends StatefulWidget {
  const ShoppingPage({super.key});

  @override
  State<ShoppingPage> createState() => _ShoppingPageState();
}

class _ShoppingPageState extends State<ShoppingPage> {
  final HomeCategoryController homeCategoryController =
      Get.put(HomeCategoryController());
  // void toggleWishlist(int index) {
  //   setState(() {
  //     products[index].isWishlisted = !products[index].isWishlisted;
  //   });
  // }

  int _selectedFilterIndex = -1;

  void onBottomNavigationItemTapped(int index) {
    setState(() {});
  }

  void _onFilterButtonTapped(int index) {
    setState(() {
      _selectedFilterIndex = index;
    });
    homeCategoryController.sortProducts(index);
  }

  @override
  Widget build(BuildContext context) {
    var screenSize = MediaQuery.of(context).size;
    var width = screenSize.width;
    var height = screenSize.height;
    Get.put(HomeCategoryController());

    return Scaffold(
      appBar: AppBar(
        title: Column(
          children: [
            const SizedBox(
              height: 10,
            ),
            Container(
              width: width * 0.80,
              height: height * 0.05,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                color: Appcolors.cyan,
              ),
              child: TextFormField(
                decoration: InputDecoration(
                  hintText: 'Search',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8.0),
                    borderSide: const BorderSide(
                      color: Appcolors.grey,
                      width: 1,
                    ),
                  ),
                  filled: true,
                  fillColor: Appcolors.filltextfield,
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
                      builder: (context) => const ShoppingSerachPage(),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(width * 0.02),
        child: Column(
          children: [
            const Divider(
              color: Color.fromARGB(255, 205, 204, 204),
              thickness: 1,
            ),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Padding(
                padding: EdgeInsets.all(height * 0.01),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildFilterButton(
                      0,
                      'Top Rated',
                    ),
                    SizedBox(width: width * 0.03),
                    _buildFilterButton(1, 'Offers'),
                    SizedBox(width: width * 0.03),
                    _buildFilterButton(2, 'Price: Low'),
                    SizedBox(width: width * 0.03),
                    _buildFilterButton(3, 'Price: High'),
                  ],
                ),
              ),
            ),
            GetBuilder<HomeCategoryController>(
              init: HomeCategoryController(),
              builder: (controller) {
                if (controller.isProductLoading.isTrue) {
                  return Padding(
                    padding: EdgeInsets.only(top: height * 0.2),
                    child: const Center(
                      child: CircularProgressIndicator(),
                    ),
                  );
                } else if (controller.productList.isEmpty) {
                  return Padding(
                    padding: EdgeInsets.only(top: height * 0.2),
                    child: const Center(
                      child: Text(
                        "No products found !!!",
                        style: TextStyle(
                          color: Appcolors.black,
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                        ),
                      ),
                    ),
                  );
                } else {
                  return Expanded(
                    child: GridView.builder(
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: width > 600 ? 3 : 2,
                        childAspectRatio: (width / (height / 1.5)),
                        crossAxisSpacing: width * 0.02,
                        mainAxisSpacing: width * 0.02,
                      ),
                      itemCount: controller.productList.length,
                      itemBuilder: (context, index) {
                        return ProductCard(
                          index: index,
                        );
                      },
                    ),
                  );
                }
              },
            )
          ],
        ),
      ),
      // bottomNavigationBar: BottomNavigationBar(
      //   items: const <BottomNavigationBarItem>[
      //     BottomNavigatiofnBarItem(
      //       icon: Icon(Icons.sort),
      //       label: 'Sort By',
      //     ),
      //     BottomNavigationBarItem(
      //       icon: Icon(Icons.filter_list),
      //       label: 'Filter',
      //     ),
      //   ],
      //   currentIndex: _selectedIndex,
      //   onTap: _onBottomNavigationItemTapped,
      // ),
    );
  }

  Widget _buildFilterButton(int index, String text) {
    final isSelected = _selectedFilterIndex == index;

    return ElevatedButton(
      onPressed: () => _onFilterButtonTapped(index),
      style: ElevatedButton.styleFrom(
        foregroundColor: isSelected ? Appcolors.forestGreen : Appcolors.black,
        backgroundColor: Appcolors.pureWhite,
        side: BorderSide(
          color: isSelected ? Appcolors.forestGreen : Appcolors.transparent,
          width: 2,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        padding: EdgeInsets.symmetric(
          horizontal: MediaQuery.of(context).size.width * 0.03,
          vertical: MediaQuery.of(context).size.height * 0.01,
        ),
      ),
      child: Text(
        text,
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
    );
  }
}
