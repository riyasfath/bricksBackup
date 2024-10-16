import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../designs/ResponsiveInfo.dart';
import '../generated/appColors.dart';
import '../generated/assets.dart';

class SaleReportSeller extends StatefulWidget {
   const SaleReportSeller({super.key}) ;

  @override
  _SaleReportSellerState createState() => _SaleReportSellerState();
}

class _SaleReportSellerState extends State<SaleReportSeller> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text("Sales Resport",style: TextStyle(color:Appcolors.black,fontSize: ResponsiveInfo.isMobile(context)?18:20),),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [


                const SizedBox(height: 20),
                _buildSalesChart(),
                const SizedBox(height: 20),
                _buildSalesChart(),
                const SizedBox(height: 20),
                _buildOrdersSection(),
              ],
            ),
          ),
        ),
      ),

    );
  }

  Widget _buildProfileSection() {
    return  const Row(


      children: [

        Expanded(flex: 2,child: Row(
          children: [

            Expanded(child: CircleAvatar(
              radius: 30,
              backgroundImage: AssetImage(Assets.assetsProfile), // Add your profile image here
            ),flex: 1,),
            Expanded(child:  Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Welcome!',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                Text(
                  'Pioneer Constructions',
                  style: TextStyle(fontSize: 16,color:  Appcolors.forestGreen,
                ),),
                SizedBox(height: 8),

              ],
            ),flex: 2,)


          ],
        ),),

        Expanded(flex: 1,child: Icon(Icons.headphones),)




      ],
    );
  }

  Widget _buildSalesChart() {
    return Column(
      children: [
        const Align(
            alignment: Alignment.centerLeft,
            child: Text("Today's Sales",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 18),)),
        const SizedBox(height: 15,),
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
                bottomTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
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
            child: Text("Shortcuts",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 18),)),
        const SizedBox(height: 15,),
        GridView.count(
          shrinkWrap: true,
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 10,
          children: [
            _buildShortcutCard('Sales', Icons.bar_chart, Appcolors.lightblue),
            _buildShortcutCard('Products', Icons.shopping_bag, Appcolors.lightgreen),
            _buildShortcutCard('Orders', Icons.shopping_cart, Appcolors.pinktext),
            _buildShortcutCard('Stocks', Icons.inventory, Appcolors.yellowaccent),
          ],
        ),
      ],
    );
  }

  Widget _buildShortcutCard(String title, IconData icon, Color color) {
    return Card(

      color: color,
      child: InkWell(
        onTap: () {},
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 50, color: Appcolors.pureWhite),
              const SizedBox(height: 10),
              Text(
                title,
                style: const TextStyle(fontSize: 18, color: Appcolors.pureWhite),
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
          child:  Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Expanded(flex: 1,child: Text(
                    "Today's Orders",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),),

                  Expanded(flex: 1,child: Stack(

                    children: [
                      Align(
                        alignment: FractionalOffset.topRight,
                        child: Image.asset(Assets.homecategoryArrow,width: ResponsiveInfo.isMobile(context)?20:25,height: ResponsiveInfo.isMobile(context)?20:25,),
                      )
                    ],
                  ),)

                ],
              )

              ,
              const SizedBox(height: 8),
              _buildOrderItem('Cement Bags (50 KG)', 5, 'Ernakulam'),
              _buildOrderItem('Cement Bags (25 KG)', 2, 'Kottayam'),
              _buildOrderItem('Cement Bags (50 KG)', 5, 'Ernakulam'),
              _buildOrderItem('Cement Bags (25 KG)', 2, 'Kottayam'),
            ],
          ),
        ),
        Align(
          alignment: FractionalOffset.centerRight,
          child:Padding(
            padding: EdgeInsets.fromLTRB(0, ResponsiveInfo.isMobile(context)?80:100, 0, 0),

            child:ClipOval(
              child: Material(
                color: Appcolors.darkGreen, // Button color
                child: InkWell(
                  splashColor: Appcolors.forestGreen, // Splash color
                  onTap: () {},
                  child: SizedBox(width: ResponsiveInfo.isMobile(context)?66:77, height: ResponsiveInfo.isMobile(context)?66:77, child: Icon(Icons.add,color: Colors.white,size: ResponsiveInfo.isMobile(context)?26:40,)),
                ),
              ),
            )  ,
          )

          ,
        )
        ,
      ],
    )


    ;
  }

  Widget _buildOrderItem(String productName, int quantity, String location) {
    return Card(
      child: ListTile(
        leading: Image.asset(Assets.homecategoryCementbag, width: 50, height: 50), // Add your product image here
        title: Text(productName),
        subtitle: Text('Quantity: $quantity\nOrder from: $location'),
      ),
    );
  }
}
