import 'package:bricksnmix/Controller/HomeCategoryController.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../Widgets/product_card.dart';
import '../domain/Product.dart';
import '../generated/appColors.dart';
import '../generated/assets.dart';

class ShoppingPage extends StatefulWidget {
  const ShoppingPage({super.key});

  @override
  State<ShoppingPage> createState() => _ShoppingPageState();
}

class _ShoppingPageState extends State<ShoppingPage> {
  List<Product> products = [
    Product(
      name: 'Cement Bags',
      originalprice: 250,
      offerPrice: 100,
      image: Assets.homecategoryCementbag,
      discount: "50%",
      isWishlisted: false,
    ),
    Product(
      name: 'Cement Bags',
      originalprice: 450,
      offerPrice: 300,
      image: Assets.homecategoryCementbag,
      discount: "10%",
      isWishlisted: false,
    ),
    Product(
      name: 'Cement Bags',
      originalprice: 280,
      offerPrice: 200,
      image: Assets.homecategoryCementbag,
      discount: "30%",
      isWishlisted: false,
    ),
    Product(
      name: 'Cement Bags',
      originalprice: 280,
      offerPrice: 200,
      image: Assets.homecategoryCementbag,
      discount: "30%",
      isWishlisted: false,
    ),
    Product(
      name: 'Cement Bags',
      originalprice: 280,
      offerPrice: 200,
      image: Assets.homecategoryCementbag,
      discount: "30%",
      isWishlisted: false,
    ),
  ];

  void toggleWishlist(int index) {
    setState(() {
      products[index].isWishlisted = !products[index].isWishlisted;
    });
  }

  int _selectedIndex = 0;
  int _selectedFilterIndex = -1;

  void _onBottomNavigationItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  void _onFilterButtonTapped(int index) {
    setState(() {
      _selectedFilterIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    var screenSize = MediaQuery.of(context).size;
    var width = screenSize.width;
    var height = screenSize.height;
    final HomeCategoryController homeCategoryController =
        Get.put(HomeCategoryController());

    return Scaffold(
      appBar: AppBar(
        title: Column(
          children: [
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                color: Appcolors.cyan,
              ),
              child: TextFormField(
                decoration: InputDecoration(
                  hintText: 'Search',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8.0),
                    borderSide: BorderSide.none,
                  ),
                  filled: true,
                  fillColor: Appcolors.filltextfield,
                  suffixIcon: const Icon(Icons.search),
                ),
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
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Padding(
                // padding: const EdgeInsets.all(8.0),
                padding: EdgeInsets.all(
                    height * 0.01), // Dynamic padding for filter row
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildFilterButton(
                      0,
                      'Top Rated',
                    ),
                    // SizedBox(
                    //   width: 10,
                    // ),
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
            GetBuilder(
              init: HomeCategoryController(),
              builder: (controller) {
                if (controller.isProductLoading.isTrue) {
                  return const Padding(
                    padding: EdgeInsets.only(top: 150),
                    child: Center(
                      child: CircularProgressIndicator(),
                    ),
                  );
                } else if (controller.productList.isEmpty) {
                  return const Padding(
                    padding: EdgeInsets.only(top: 150),
                    child: Center(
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
                        crossAxisCount: 2,
                        childAspectRatio: (width / (height / 1.5)),
                        crossAxisSpacing: 6.0,
                        mainAxisSpacing: 6.0,
                      ),
                      itemCount: homeCategoryController.productList.isNotEmpty
                          ? homeCategoryController.productList.length
                          : 0,
                      itemBuilder: (context, index) {
                        return ProductCard(
                          index: index,
                          toggleWishlist: () => toggleWishlist(index),
                        );
                      },
                    ),
                  );
                }
              },
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.sort),
            label: 'Sort By',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.filter_list),
            label: 'Filter',
          ),
        ],
        currentIndex: _selectedIndex,
        onTap: _onBottomNavigationItemTapped,
      ),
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
      ),
      child: Text(
        text,
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
    );
  }
}
