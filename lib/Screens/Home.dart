import 'package:bricksnmix/Controller/HomeController.dart';
import 'package:bricksnmix/Screens/Account_Screen.dart';
import 'package:bricksnmix/Screens/fragments/Dashboard.dart';
import 'package:bricksnmix/Screens/fragments/categories.dart';
import 'package:bricksnmix/Screens/fragments/orders.dart';
import 'package:bricksnmix/Screens/fragments/profile.dart';

import 'package:bricksnmix/Screens/splash.dart';
import 'package:bricksnmix/designs/ResponsiveInfo.dart';
import 'package:bricksnmix/generated/appColors.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../generated/assets.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  static final List<Widget> _Widgetoptions = <Widget>[
    const Dashboard(),
    const CategoriesScreen(),
    const Orders(),
    const Profile(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    HomeController homeController = Get.put(HomeController());
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            flex: 6,
            child: Center(
              child: _Widgetoptions.elementAt(_selectedIndex),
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
                            ?  Appcolors.forestGreen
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
                            ?  Appcolors.forestGreen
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
                  BottomNavigationBarItem(
                    icon: ColorFiltered(
                      colorFilter: ColorFilter.mode(
                        (_selectedIndex == 2)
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
                        (_selectedIndex == 3)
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
                selectedItemColor:  Appcolors.forestGreen,
                iconSize: ResponsiveInfo.isMobile(context) ? 30 : 40,
                backgroundColor: Appcolors.pureWhite,
                onTap: _onItemTapped,
                elevation: 5,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
