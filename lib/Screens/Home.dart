import 'package:bricksnmix/Bindings/profile_binding.dart';
import 'package:bricksnmix/Controller/HomeController.dart';
import 'package:bricksnmix/Controller/LoginController.dart';
import 'package:bricksnmix/Controller/ProfileController.dart';
import 'package:bricksnmix/Screens/cart/my_cart.dart';
import 'package:bricksnmix/Screens/fragments/Dashboard.dart';
import 'package:bricksnmix/Screens/fragments/ProfilePage.dart';
import 'package:bricksnmix/Screens/fragments/categories.dart';
import 'package:bricksnmix/Screens/fragments/user_orders.dart';
import 'package:bricksnmix/Screens/testing_screen.dart';
import 'package:bricksnmix/Screens/wishlist/wishlist_main_screen.dart';
import 'package:bricksnmix/designs/ResponsiveInfo.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../generated/assets.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  final PageController _pageController = PageController();

  static final List<Widget> _widgetOptions = <Widget>[
    const Dashboard(),
    const CategoriesScreen(),
    const MyCart(),
    const UserOrders(),
    WishlistMainScreen(),
    const ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        if (_selectedIndex != 0) {
          setState(() {
            _selectedIndex = 0;
          });
          return false;
        }
        return true;
      },
      child: Scaffold(
        body: Column(
          children: [
            Expanded(
              flex: 6,
              child: Center(
                child: _widgetOptions.elementAt(_selectedIndex),
              ),
            ),
            Expanded(
              flex: 1,
              child: SizedBox(
                width: double.infinity,
                height: ResponsiveInfo.isMobile(context) ? 60 : 75,
                child: BottomNavigationBar(
                  unselectedItemColor: Appcolors.black26,
                  items: <BottomNavigationBarItem>[
                    BottomNavigationBarItem(
                      icon: ColorFiltered(
                        colorFilter: ColorFilter.mode(
                          (_selectedIndex == 0)
                              ? Appcolors.forestGreen
                              : Appcolors.black26,
                          BlendMode.srcIn,
                        ),
                        child: Image.asset(
                          Assets.iconsHome,
                          width: ResponsiveInfo.isMobile(context) ? 30 : 40,
                          height: ResponsiveInfo.isMobile(context) ? 30 : 40,
                        ),
                      ),
                      label: 'Home',
                    ),
                    BottomNavigationBarItem(
                      icon: ColorFiltered(
                        colorFilter: ColorFilter.mode(
                          (_selectedIndex == 1)
                              ? Appcolors.forestGreen
                              : Appcolors.black26,
                          BlendMode.srcIn,
                        ),
                        child: Image.asset(
                          Assets.iconsCategory,
                          width: ResponsiveInfo.isMobile(context) ? 30 : 40,
                          height: ResponsiveInfo.isMobile(context) ? 30 : 40,
                        ),
                      ),
                      label: 'Categories',
                    ),

                    // ----- cart ---

                    BottomNavigationBarItem(
                      icon: Stack(
                        children: [
                          // Cart icon with ColorFiltered
                          ColorFiltered(
                            colorFilter: ColorFilter.mode(
                              (_selectedIndex == 2)
                                  ? Appcolors.forestGreen
                                  : Appcolors.black26,
                              BlendMode.srcIn,
                            ),
                            child: Image.asset(
                              Assets.iconsCart,
                              width: ResponsiveInfo.isMobile(context) ? 30 : 40,
                              height:
                                  ResponsiveInfo.isMobile(context) ? 30 : 40,
                            ),
                          ),
                          // Cart count badge
                          Positioned(
                            right: 0, // Adjust the position as needed
                            top: 0, // Adjust the position as needed
                            child: Obx(() {
                              final LoginController loginController =
                                  Get.find();
                              return loginController.cartCount > 0
                                  ? Container(
                                      padding: const EdgeInsets.all(
                                          4), 
                                      decoration: const BoxDecoration(
                                        color: Colors
                                            .red, // Background color for the count badge
                                        shape: BoxShape.circle,
                                      ),
                                      child: Text(
                                        '${loginController.cartCount}', // Display cart count
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 12, // Adjust font size
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    )
                                  : const SizedBox(); // Hide badge if cart count is 0
                            }),
                          ),
                        ],
                      ),
                      label: 'Cart',
                    ),

                    // ---- end ----

                    // BottomNavigationBarItem(
                    //   icon: ColorFiltered(
                    //     colorFilter: ColorFilter.mode(
                    //       (_selectedIndex == 2)
                    //           ? Appcolors.forestGreen
                    //           : Appcolors.black26,
                    //       BlendMode.srcIn,
                    //     ),
                    //     child: Image.asset(
                    //       Assets.iconsCart,
                    //       width: ResponsiveInfo.isMobile(context) ? 30 : 40,
                    //       height: ResponsiveInfo.isMobile(context) ? 30 : 40,
                    //     ),
                    //   ),
                    //   label: 'Cart',
                    // ),
                    BottomNavigationBarItem(
                      icon: ColorFiltered(
                        colorFilter: ColorFilter.mode(
                          (_selectedIndex == 3)
                              ? Appcolors.forestGreen
                              : Appcolors.black26,
                          BlendMode.srcIn,
                        ),
                        child: Image.asset(
                          Assets.iconsBox,
                          width: ResponsiveInfo.isMobile(context) ? 30 : 40,
                          height: ResponsiveInfo.isMobile(context) ? 30 : 40,
                        ),
                      ),
                      label: 'Orders',
                    ),
                    BottomNavigationBarItem(
                      icon: ColorFiltered(
                        colorFilter: ColorFilter.mode(
                          (_selectedIndex == 4)
                              ? Appcolors.forestGreen
                              : Appcolors.black26,
                          BlendMode.srcIn,
                        ),
                        child: Image.asset(
                          Assets.iconsWishlist,
                          width: ResponsiveInfo.isMobile(context) ? 30 : 40,
                          height: ResponsiveInfo.isMobile(context) ? 30 : 40,
                        ),
                      ),
                      label: 'Wishlist',
                    ),
                    BottomNavigationBarItem(
                      icon: ColorFiltered(
                        colorFilter: ColorFilter.mode(
                          (_selectedIndex == 5)
                              ? Appcolors.forestGreen
                              : Appcolors.black26,
                          BlendMode.srcIn,
                        ),
                        child: Image.asset(
                          Assets.iconsProfile,
                          width: ResponsiveInfo.isMobile(context) ? 30 : 40,
                          height: ResponsiveInfo.isMobile(context) ? 30 : 40,
                        ),
                      ),
                      label: 'Profile',
                    )
                  ],
                  selectedLabelStyle:
                      const TextStyle(decoration: TextDecoration.none),
                  type: BottomNavigationBarType.fixed,
                  currentIndex: _selectedIndex,
                  selectedItemColor: Appcolors.forestGreen,
                  iconSize: ResponsiveInfo.isMobile(context) ? 30 : 40,
                  backgroundColor: Appcolors.pureWhite,
                  onTap: (int index) {
                    if (index == 3) {
                      // Load ProfileController when profile tab is selected
                      if (!Get.isRegistered<ProfileController>()) {
                        ProfileBinding().dependencies();
                      }
                    }
                    setState(() {
                      _selectedIndex = index;
                    });
                  },
                  elevation: 5,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
