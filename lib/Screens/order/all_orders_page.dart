import 'package:bricksnmix/Screens/order/order_details.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:flutter/material.dart';

class AllOrdersPage extends StatelessWidget {
  final Map<String, dynamic> item = {
    'imageUrl': 'assets/homecategory/cementbag.png',
    'name': 'Cement Bags',
    'price': '280',
    'quantity': 1,
  };

  @override
  Widget build(BuildContext context) {
    var screenSize = MediaQuery.of(context).size;
    var width = screenSize.width;
    var height = screenSize.height;

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: width * 0.05,
        vertical: height * 0.02,
      ),
      child: ListView.separated(
        itemBuilder: (context, index) {
          return InkWell(
            onTap: () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => OrderDetailsPage(),
                  ));
            },
            child: Container(
              width: width, // responsive full width
              decoration: BoxDecoration(
                border: Border.all(color: Appcolors.grey),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Padding(
                padding: EdgeInsets.all(width * 0.03), // responsive padding
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Order ID",
                              style: TextStyle(
                                color: Appcolors.grey,
                                fontSize: width * 0.03, // responsive font size
                              ),
                            ),
                            SizedBox(height: height * 0.005),
                            Text(
                              "#7812657",
                              style: TextStyle(
                                color: Appcolors.black,
                                fontSize: width * 0.04, // responsive font size
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        Container(
                          height: height * 0.035,
                          width: width * 0.3,
                          decoration: BoxDecoration(
                            color: Appcolors.lightGreen,
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: Center(
                            child: Text(
                              "On Deliver",
                              style: TextStyle(
                                color: Appcolors.forestGreen,
                                fontWeight: FontWeight.bold,
                                fontSize: width * 0.03, // responsive font size
                              ),
                            ),
                          ),
                        )
                      ],
                    ),
                    SizedBox(height: height * 0.01),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Malang, Indonesia (Rounded Rectangle)
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: width * 0.03,
                            vertical: height * 0.01,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: Appcolors.grey),
                          ),
                          child: Row(
                            children: [
                              Icon(Icons.local_shipping, size: width * 0.04),
                              SizedBox(width: width * 0.02),
                              Text(
                                'Malang, Indonesia',
                                style: TextStyle(
                                  fontSize: width * 0.03,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                        // Emir's House, Indonesia (With Black Border)
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: width * 0.03,
                            vertical: height * 0.01,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: Appcolors.grey),
                          ),
                          child: Row(
                            children: [
                              Icon(Icons.location_on, size: width * 0.04),
                              SizedBox(width: width * 0.02),
                              Text(
                                "Emir's House",
                                style: TextStyle(
                                  fontSize: width * 0.03,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: height * 0.01),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: width * 0.03,
                            vertical: height * 0.01,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: Appcolors.grey),
                          ),
                          child: Row(
                            children: [
                              Text(
                                'Estimated arrival: ',
                                style: TextStyle(fontSize: width * 0.03),
                              ),
                              Text(
                                '28 May 2024',
                                style: TextStyle(
                                  fontSize: width * 0.03,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: height * 0.02),

                    // Single Product Display
                    Container(
                      width: width, // responsive width
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Padding(
                        padding:
                            EdgeInsets.all(width * 0.03), // responsive padding
                        child: Row(
                          children: [
                            Container(
                              width: width * 0.2, // responsive image size
                              height: width * 0.2,
                              decoration: BoxDecoration(
                                color: Appcolors.grey,
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Image.asset(
                                item['imageUrl'],
                                width: width * 0.15,
                                height: width * 0.15,
                              ),
                            ),
                            SizedBox(width: width * 0.05),
                            // Product Details
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item['name'],
                                  style: TextStyle(
                                    fontSize:
                                        width * 0.04, // responsive font size
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                SizedBox(height: height * 0.01),
                                Text(
                                  '₹ ${item['price']}',
                                  style: TextStyle(
                                    fontSize:
                                        width * 0.04, // responsive font size
                                    color: Appcolors.black,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                SizedBox(height: height * 0.01),
                                RichText(
                                  text: TextSpan(
                                    children: [
                                      TextSpan(
                                        text: 'Quantity: ',
                                        style: TextStyle(
                                          fontSize: width *
                                              0.03, // responsive font size
                                          color: Colors.grey,
                                        ),
                                      ),
                                      TextSpan(
                                        text: '${item['quantity']}',
                                        style: TextStyle(
                                          color: Appcolors.black,
                                          fontSize: width *
                                              0.04, // responsive font size
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
        separatorBuilder: (context, index) => SizedBox(height: height * 0.02),
        itemCount: 3,
      ),
    );
  }
}
