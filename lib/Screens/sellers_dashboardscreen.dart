import 'package:bricksnmix/Screens/Home.dart';
import 'package:bricksnmix/Screens/Seller/product_page.dart';
import 'package:bricksnmix/Screens/Seller/seller_profile.dart';
import 'package:bricksnmix/Screens/Seller/stock_page.dart';
import 'package:bricksnmix/Screens/sale_report_seller.dart';
import 'package:bricksnmix/designs/ResponsiveInfo.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:get/get.dart';

import '../generated/assets.dart';

class SellersDashboardscreen extends StatefulWidget {
  const SellersDashboardscreen({super.key});

  @override
  State<SellersDashboardscreen> createState() => _SellersDashboardscreenState();
}

class _SellersDashboardscreenState extends State<SellersDashboardscreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildProfileSection(),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Appcolors.grey.shade200,
                      foregroundColor: Appcolors.black,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10)),
                    ),
                    child: const Text('Edit Profile'),
                  ),
                ),
                const SizedBox(height: 20),
                _buildSalesChart(),
                const SizedBox(height: 20),
                _buildShortcuts(),
                const SizedBox(height: 20),
                _buildOrdersSection(),
              ],
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          print("1111");
        },
        shape: const CircleBorder(),
        backgroundColor: Appcolors.darkGreen,
        tooltip: 'Increment',
        child: const Icon(Icons.add, color: Appcolors.pureWhite, size: 32),
      ),
      // floatingActionButtonLocation: FloatingActionButtonLocation.miniCenterTop,
    );
  }

  Widget _buildProfileSection() {
    return Row(
      children: [
        Expanded(
          flex: 2,
          child: Row(
            children: [
              // Image.asset(
              //   Assets.logo,
              //   width: double.infinity,
              //   height: MediaQuery.of(context).size.width / 1.75,
              // ),
              // CircleAvatar(
              //   radius: 30,
              //   // backgroundImage: Image.asset(Assets.logo),
              // ),
              GestureDetector(
                onTap: () {
                  Get.to(() => SellerProfile());
                },
                child: const CircleAvatar(
                  radius: 30,
                  // backgroundImage: Image.asset(Assets.logo),
                ),
              ),
              const SizedBox(width: 10),
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Welcome!',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'Pioneer Constructions',
                    style: TextStyle(
                      fontSize: 16,
                      color: Appcolors.forestGreen,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: 8),
                ],
              ),
            ],
          ),
        ),
        InkWell(
          onTap: () {
            Get.offAll(() => const HomeScreen());
          },
          child: const Icon(Icons.headphones),
        ),
      ],
    );
  }

  Widget _buildSalesChart() {
    return Column(
      children: [
        const Align(
            alignment: Alignment.centerLeft,
            child: Text(
              "Today's Sales",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            )),
        const SizedBox(
          height: 15,
        ),
        Container(
          height: 200,
          padding: const EdgeInsets.all(8.0),
          decoration: BoxDecoration(
            color: Appcolors.grey.shade200,
            borderRadius: BorderRadius.circular(16),
          ),
          child: LineChart(
            LineChartData(
              gridData: const FlGridData(show: true),
              titlesData: const FlTitlesData(
                leftTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: false,
                  ),
                ),
                rightTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: false,
                  ),
                ),
                topTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: false,
                  ),
                ),
                bottomTitles:
                    AxisTitles(sideTitles: SideTitles(showTitles: false)),
              ),
              borderData: FlBorderData(show: false),
              lineBarsData: [
                LineChartBarData(
                  spots: [
                    const FlSpot(0, 3),
                    const FlSpot(1, 1),
                    const FlSpot(2, 4),
                    const FlSpot(3, 3),
                    const FlSpot(4, 2),
                    const FlSpot(5, 5),
                    const FlSpot(6, 4),
                  ],
                  isCurved: true,
                  color: Appcolors.orange,
                  barWidth: 4,
                  belowBarData: BarAreaData(show: false),
                  dotData: const FlDotData(show: false),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildShortcuts() {
    return Column(
      children: [
        const Align(
          alignment: Alignment.centerLeft,
          child: Text(
            "Shortcuts",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),
        ),
        const SizedBox(
          height: 15,
        ),
        SizedBox(
          height: 240,
          child: GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            crossAxisSpacing: 16,
            mainAxisSpacing: 10,
            childAspectRatio: 1.65,
            children: [
              _buildShortcutCard('Sales', Assets.assetsSalesgraph,
                  Appcolors.salecolor, Appcolors.saletextcolor),
              _buildShortcutCard('Products', Assets.assetsGoods,
                  Appcolors.productcolor, Appcolors.producttextcolor),
              _buildShortcutCard('Orders', Assets.assetsBox,
                  Appcolors.ordercolor, Appcolors.ordertextcolor),
              _buildShortcutCard('Stocks', Assets.assetsStock,
                  Appcolors.stockcolor2, Appcolors.stocktextcolor),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildShortcutCard(
      String title, String icon, Color color, Color textcolor) {
    return Card(
      color: color,
      child: InkWell(
        onTap: () {
          if (title.compareTo("Sales") == 0) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => SaleReportSeller()),
            );
          }
          if (title.compareTo("Products") == 0) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const ProductPage()),
            );
          }
          if (title.compareTo("Stocks") == 0) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const StockPage()),
            );
          }

          // if (title.compareTo("Stocks") == 0) {
          //   Navigator.push(
          //     context,
          //     MaterialPageRoute(builder: (context) => const StockPage()),
          //   );
          // }
        },
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset(
                icon,
                width: ResponsiveInfo.isMobile(context) ? 30 : 35,
                height: ResponsiveInfo.isMobile(context) ? 30 : 35,
              ),
              const SizedBox(height: 10),
              Text(
                title,
                style: TextStyle(
                    fontSize: ResponsiveInfo.isMobile(context) ? 14 : 17,
                    color: textcolor),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOrdersSection() {
    return Stack(
      children: [
        Align(
          alignment: FractionalOffset.topCenter,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Expanded(
                    flex: 1,
                    child: Text(
                      "Today's Orders",
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                  ),
                  Expanded(
                    flex: 1,
                    child: Stack(
                      children: [
                        Align(
                          alignment: FractionalOffset.topRight,
                          child: Image.asset(
                            Assets.homecategoryArrow,
                            width: ResponsiveInfo.isMobile(context) ? 20 : 25,
                            height: ResponsiveInfo.isMobile(context) ? 20 : 25,
                          ),
                        )
                      ],
                    ),
                  )
                ],
              ),
              const SizedBox(height: 8),
              _buildOrderItem('Cement Bags (50 KG)', 5, 'Ernakulam'),
              _buildOrderItem('Cement Bags (25 KG)', 2, 'Kottayam'),
              _buildOrderItem('Cement Bags (50 KG)', 5, 'Ernakulam'),
              _buildOrderItem('Cement Bags (25 KG)', 2, 'Kottayam'),
            ],
          ),
        ),

        // Align(
        //   alignment: FractionalOffset.centerRight,
        //   child: Padding(
        //     padding: EdgeInsets.fromLTRB(
        //         0, ResponsiveInfo.isMobile(context) ? 80 : 100, 0, 0),
        //     child: ClipOval(
        //       child: Material(
        //         color: Color(0xff106939), // Button color
        //         child: InkWell(
        //           splashColor: Colors.green, // Splash color
        //           onTap: () {},
        //           child: SizedBox(
        //               width: ResponsiveInfo.isMobile(context) ? 66 : 77,
        //               height: ResponsiveInfo.isMobile(context) ? 66 : 77,
        //               child: Icon(
        //                 Icons.add,
        //                 color: Colors.white,
        //                 size: ResponsiveInfo.isMobile(context) ? 26 : 40,
        //               )),
        //         ),
        //       ),
        //     ),
        //   ),
        // ),
      ],
    );
  }

  Widget _buildOrderItem(String productName, int quantity, String location) {
    return Card(
      child: ListTile(
        leading:
            Image.asset(Assets.homecategoryCementbag, width: 50, height: 50),
        title: Text(productName),
        subtitle: Text('Quantity: $quantity\nOrder from: $location'),
      ),
    );
  }
}
