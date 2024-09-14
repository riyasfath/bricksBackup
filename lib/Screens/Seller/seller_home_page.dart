import 'package:bricksnmix/Screens/sellers_dashboardscreen.dart';
import 'package:bricksnmix/designs/ResponsiveInfo.dart';
import 'package:flutter/material.dart';

import '../../generated/appColors.dart';
import '../../generated/assets.dart';

class SellersHomepage extends StatefulWidget {
  const SellersHomepage({super.key});

  @override
  State<SellersHomepage> createState() => _SellersHomepageState();
}

class _SellersHomepageState extends State<SellersHomepage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Stack(
        children: [
          Align(
            alignment: FractionalOffset.topCenter,
            child: Column(
              children: [
                Expanded(
                  flex: 1,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        flex: 1,
                        child: Image.asset(
                            Assets.homecategoryFindcustomers),
                      ),
                      Expanded(
                        flex: 1,
                        child: Container(
                          height: ResponsiveInfo.isMobile(context) ? 200 : 230,
                          width: ResponsiveInfo.isMobile(context) ? 150 : 180,
                          decoration: const BoxDecoration(
                            color: Appcolors.forestGreen,
                            borderRadius: BorderRadiusDirectional.only(
                                topStart: Radius.circular(100),
                                bottomStart: Radius.circular(100)),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                "Find\nMore\nCustomers.",
                                style: TextStyle(
                                  fontSize: ResponsiveInfo.isMobile(context)
                                      ? 18
                                      : 22,
                                  fontWeight: FontWeight.bold,
                                  color: Appcolors.pureWhite,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  flex: 1,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        flex: 1,
                        child: Container(
                          height: ResponsiveInfo.isMobile(context) ? 200 : 230,
                          width: ResponsiveInfo.isMobile(context) ? 150 : 180,
                          decoration: const BoxDecoration(
                            color: Appcolors.forestGreen,
                            borderRadius: BorderRadiusDirectional.only(
                                topEnd: Radius.circular(100),
                                bottomEnd: Radius.circular(100)),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                "Increase\nSales.",
                                style: TextStyle(
                                  fontSize: ResponsiveInfo.isMobile(context)
                                      ? 18
                                      : 22,
                                  fontWeight: FontWeight.bold,
                                  color: Appcolors.pureWhite,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 1,
                        child: Image.asset(Assets.homecategoryFind2),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  flex: 1,
                  child: Stack(
                    children: [
                      Align(
                        alignment: FractionalOffset.center,
                        child: Padding(
                          padding: const EdgeInsets.all(20.0),
                          child: SizedBox(
                            width: double.infinity,
                            height: ResponsiveInfo.isMobile(context) ? 60 : 75,
                            child: ElevatedButton(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        const SellersDashboardscreen(),
                                  ),
                                );
                              },
                              style: ElevatedButton.styleFrom(
                                  backgroundColor:
                                  Appcolors.forestGreen, // Button color
                                  padding: EdgeInsets.symmetric(vertical: 20.0),
                                  textStyle: TextStyle(fontSize: 18),
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10))),
                              child: const Text(
                                'Get Started',
                                style: TextStyle(color: Appcolors.pureWhite),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
