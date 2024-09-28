import 'package:bricksnmix/Screens/address/select_address.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../designs/ResponsiveInfo.dart';
import '../generated/appColors.dart';
import '../generated/assets.dart';

class OrderSummary extends StatefulWidget {
  const OrderSummary({super.key});

  @override
  State<OrderSummary> createState() => _OrderSummaryState();
}

class _OrderSummaryState extends State<OrderSummary> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Order Summary',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Get.back();
          },
        ),
      ),
      body: Column(
        children: [
          Expanded(
            flex: 1,
            child: Padding(
              padding:
                  EdgeInsets.all(ResponsiveInfo.isMobile(context) ? 5 : 10),
              child: ListView.builder(
                itemCount: 1,
                itemBuilder: (BuildContext context, int index) {
                  return GestureDetector(
                    child: Padding(
                      padding: EdgeInsets.all(
                          ResponsiveInfo.isMobile(context) ? 10 : 14),
                      child: Container(
                        width: double.infinity,
                        height: ResponsiveInfo.isMobile(context) ? 130 : 170,
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: Appcolors.black26,
                          ),
                          borderRadius:
                              const BorderRadius.all(Radius.circular(10)),
                          color: Appcolors.pureWhite,
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  flex: 1,
                                  child: Image.asset(
                                    Assets.homecategoryCementbag,
                                    width: ResponsiveInfo.isMobile(context)
                                        ? 100
                                        : 120,
                                    height: ResponsiveInfo.isMobile(context)
                                        ? 100
                                        : 120,
                                    fit: BoxFit.fill,
                                  ),
                                ),
                                Expanded(
                                  flex: 2,
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.all(5),
                                        child: Text(
                                          "Cement Bags 25 kg",
                                          maxLines: 2,
                                          style: TextStyle(
                                            fontSize:
                                                ResponsiveInfo.isMobile(context)
                                                    ? 13
                                                    : 15,
                                            fontWeight: FontWeight.bold,
                                          ),
                                          textAlign: TextAlign.center,
                                        ),
                                      ),
                                      Padding(
                                          padding: const EdgeInsets.all(5),
                                          child: Text(
                                            "Quantity - 1",
                                            maxLines: 1,
                                            style: TextStyle(
                                              fontSize: ResponsiveInfo.isMobile(
                                                      context)
                                                  ? 11
                                                  : 13,
                                              fontWeight: FontWeight.bold,
                                            ),
                                            textAlign: TextAlign.center,
                                          )),
                                      Padding(
                                        padding: const EdgeInsets.all(5),
                                        child: Text(
                                          "\$ 2.0",
                                          maxLines: 2,
                                          style: TextStyle(
                                            fontSize:
                                                ResponsiveInfo.isMobile(context)
                                                    ? 17
                                                    : 19,
                                            fontWeight: FontWeight.bold,
                                          ),
                                          textAlign: TextAlign.center,
                                        ),
                                      ),
                                    ],
                                  ),
                                )
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    onTap: () {
                      // Navigator.push(context,
                      //     MaterialPageRoute(builder:
                      //         (context) =>
                      //         OrderDetailsScreen()
                      //     )
                      // );
                    },
                  );
                },
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Padding(
                    padding: EdgeInsets.fromLTRB(
                        ResponsiveInfo.isMobile(context) ? 20 : 30,
                        0,
                        ResponsiveInfo.isMobile(context) ? 20 : 30,
                        0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          flex: 1,
                          child: Text(
                            "Delivery to:",
                            style: TextStyle(
                              fontSize:
                                  ResponsiveInfo.isMobile(context) ? 20 : 25,
                              fontWeight: FontWeight.bold,
                              color: Appcolors.black,
                            ),
                          ),
                        ),
                        InkWell(
                          onTap: () {
                            Get.to(() => const SelectAddress());
                          },
                          child: Container(
                            height: 30,
                            width: 100,
                            decoration: BoxDecoration(
                              borderRadius: const BorderRadius.all(
                                Radius.circular(5.0),
                              ),
                              border: Border.all(color: Appcolors.grey),
                            ),
                            child: const Center(
                              child: Text(
                                "Change",
                                style: TextStyle(
                                  color: Appcolors.forestGreen,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        )
                        // Expanded(
                        //   flex: 1,
                        //   child: Stack(
                        //     children: [
                        //       Align(
                        //         alignment: FractionalOffset.topRight,
                        //         child: Icon(
                        //           Icons.more_horiz,
                        //           color: Appcolors.black,
                        //           size: ResponsiveInfo.isMobile(context)
                        //               ? 30
                        //               : 35,
                        //         ),
                        //       )
                        //     ],
                        //   ),
                        // )
                      ],
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.fromLTRB(
                      ResponsiveInfo.isMobile(context) ? 20 : 30,
                      ResponsiveInfo.isMobile(context) ? 5 : 8,
                      ResponsiveInfo.isMobile(context) ? 20 : 30,
                      ResponsiveInfo.isMobile(context) ? 5 : 8,
                    ),
                    child: Text(
                      "Expected Delivery Date : 14th April 2024",
                      style: TextStyle(
                        color: Appcolors.black,
                        fontSize: ResponsiveInfo.isMobile(context) ? 15 : 18,
                        fontWeight: FontWeight.w500,
                      ),
                      maxLines: 1,
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.fromLTRB(
                      ResponsiveInfo.isMobile(context) ? 20 : 30,
                      0,
                      ResponsiveInfo.isMobile(context) ? 20 : 30,
                      0,
                    ),
                    child: ListView.builder(
                      itemCount: 2,
                      shrinkWrap: true,
                      primary: false,
                      itemBuilder: (BuildContext context, int index) {
                        return Padding(
                          padding: EdgeInsets.all(
                              ResponsiveInfo.isMobile(context) ? 10 : 14),
                          child: Container(
                            width: double.infinity,
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: Appcolors.black26,
                              ),
                              borderRadius:
                                  const BorderRadius.all(Radius.circular(10)),
                              color: Appcolors.transparent,
                            ),
                            child: ListTile(
                              leading: Icon(
                                Icons.radio_button_checked,
                                color: Appcolors.checkboxcolor,
                                size:
                                    ResponsiveInfo.isMobile(context) ? 25 : 30,
                              ),
                              title: Text(
                                "Adam Johns\nHouse Name, Place, District, State\n682352",
                                style: TextStyle(
                                  color: Appcolors.textcolor2,
                                  fontSize: ResponsiveInfo.isMobile(context)
                                      ? 14
                                      : 17,
                                ),
                                maxLines: 3,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.fromLTRB(
                        ResponsiveInfo.isMobile(context) ? 30 : 40,
                        0,
                        ResponsiveInfo.isMobile(context) ? 30 : 40,
                        0),
                    child: Container(
                      width: double.infinity,
                      height: ResponsiveInfo.isMobile(context) ? 210 : 240,
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: Appcolors.black26,
                        ),
                        borderRadius:
                            const BorderRadius.all(Radius.circular(10)),
                        color: Appcolors.transparent,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Padding(
                              padding: EdgeInsets.fromLTRB(
                                ResponsiveInfo.isMobile(context) ? 20 : 30,
                                ResponsiveInfo.isMobile(context) ? 5 : 8,
                                ResponsiveInfo.isMobile(context) ? 20 : 30,
                                ResponsiveInfo.isMobile(context) ? 5 : 8,
                              ),
                              child: Text(
                                "Price Details",
                                style: TextStyle(
                                  color: Appcolors.black,
                                  fontSize: ResponsiveInfo.isMobile(context)
                                      ? 12
                                      : 14,
                                  fontWeight: FontWeight.bold,
                                ),
                                maxLines: 1,
                              )),
                          Padding(
                            padding: EdgeInsets.all(
                                ResponsiveInfo.isMobile(context) ? 8 : 10),
                            child: Container(
                              width: double.infinity,
                              height: 1,
                              color: Appcolors.containercolor,
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.fromLTRB(
                              ResponsiveInfo.isMobile(context) ? 20 : 30,
                              ResponsiveInfo.isMobile(context) ? 5 : 8,
                              ResponsiveInfo.isMobile(context) ? 20 : 30,
                              ResponsiveInfo.isMobile(context) ? 5 : 8,
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  flex: 1,
                                  child: Text(
                                    "Original Price",
                                    style: TextStyle(
                                      color: Appcolors.textcolor3,
                                      fontSize: ResponsiveInfo.isMobile(context)
                                          ? 12
                                          : 14,
                                      fontWeight: FontWeight.bold,
                                    ),
                                    maxLines: 1,
                                  ),
                                ),
                                Expanded(
                                  flex: 1,
                                  child: Stack(
                                    children: [
                                      Align(
                                        alignment: FractionalOffset.topRight,
                                        child: Text(
                                          "\$ 3.20",
                                          style: TextStyle(
                                            color: Appcolors.textcolor3,
                                            fontSize:
                                                ResponsiveInfo.isMobile(context)
                                                    ? 12
                                                    : 14,
                                            fontWeight: FontWeight.bold,
                                          ),
                                          maxLines: 1,
                                        ),
                                      )
                                    ],
                                  ),
                                )
                              ],
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.fromLTRB(
                                ResponsiveInfo.isMobile(context) ? 20 : 30,
                                ResponsiveInfo.isMobile(context) ? 5 : 8,
                                ResponsiveInfo.isMobile(context) ? 20 : 30,
                                ResponsiveInfo.isMobile(context) ? 5 : 8),
                            child: Row(
                              children: [
                                Expanded(
                                  flex: 1,
                                  child: Text(
                                    "Offer Price",
                                    style: TextStyle(
                                      color: Appcolors.textcolor3,
                                      fontSize: ResponsiveInfo.isMobile(context)
                                          ? 12
                                          : 14,
                                      fontWeight: FontWeight.bold,
                                    ),
                                    maxLines: 1,
                                  ),
                                ),
                                Expanded(
                                  flex: 1,
                                  child: Stack(
                                    children: [
                                      Align(
                                        alignment: FractionalOffset.topRight,
                                        child: Text(
                                          "\$ 3.20",
                                          style: TextStyle(
                                            color: Appcolors.textcolor3,
                                            fontSize:
                                                ResponsiveInfo.isMobile(context)
                                                    ? 12
                                                    : 14,
                                            fontWeight: FontWeight.bold,
                                          ),
                                          maxLines: 1,
                                        ),
                                      )
                                    ],
                                  ),
                                )
                              ],
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.fromLTRB(
                                ResponsiveInfo.isMobile(context) ? 20 : 30,
                                ResponsiveInfo.isMobile(context) ? 5 : 8,
                                ResponsiveInfo.isMobile(context) ? 20 : 30,
                                ResponsiveInfo.isMobile(context) ? 5 : 8),
                            child: Row(
                              children: [
                                Expanded(
                                  flex: 1,
                                  child: Text(
                                    "Quantity",
                                    style: TextStyle(
                                      color: Appcolors.textcolor3,
                                      fontSize: ResponsiveInfo.isMobile(context)
                                          ? 12
                                          : 14,
                                      fontWeight: FontWeight.bold,
                                    ),
                                    maxLines: 1,
                                  ),
                                ),
                                Expanded(
                                  flex: 1,
                                  child: Stack(
                                    children: [
                                      Align(
                                        alignment: FractionalOffset.topRight,
                                        child: Text(
                                          "1",
                                          style: TextStyle(
                                            color: Appcolors.textcolor3,
                                            fontSize:
                                                ResponsiveInfo.isMobile(context)
                                                    ? 12
                                                    : 14,
                                            fontWeight: FontWeight.bold,
                                          ),
                                          maxLines: 1,
                                        ),
                                      ),
                                    ],
                                  ),
                                )
                              ],
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.fromLTRB(
                                ResponsiveInfo.isMobile(context) ? 20 : 30,
                                ResponsiveInfo.isMobile(context) ? 5 : 8,
                                ResponsiveInfo.isMobile(context) ? 20 : 30,
                                ResponsiveInfo.isMobile(context) ? 5 : 8),
                            child: Row(
                              children: [
                                Expanded(
                                  flex: 1,
                                  child: Text(
                                    "Delivery Charge",
                                    style: TextStyle(
                                      color: Appcolors.textcolor3,
                                      fontSize: ResponsiveInfo.isMobile(context)
                                          ? 12
                                          : 14,
                                      fontWeight: FontWeight.bold,
                                    ),
                                    maxLines: 1,
                                  ),
                                ),
                                Expanded(
                                  flex: 1,
                                  child: Stack(
                                    children: [
                                      Align(
                                        alignment: FractionalOffset.topRight,
                                        child: Text(
                                          "Free",
                                          style: TextStyle(
                                            color: Appcolors.black,
                                            fontSize:
                                                ResponsiveInfo.isMobile(context)
                                                    ? 12
                                                    : 14,
                                            fontWeight: FontWeight.bold,
                                          ),
                                          maxLines: 1,
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.all(
                                ResponsiveInfo.isMobile(context) ? 8 : 10),
                            child: Container(
                              width: double.infinity,
                              height: 1,
                              color: Appcolors.containercolor,
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.fromLTRB(
                                ResponsiveInfo.isMobile(context) ? 20 : 30,
                                ResponsiveInfo.isMobile(context) ? 5 : 8,
                                ResponsiveInfo.isMobile(context) ? 20 : 30,
                                ResponsiveInfo.isMobile(context) ? 5 : 8),
                            child: Row(
                              children: [
                                Expanded(
                                  flex: 1,
                                  child: Text(
                                    "SUB TOTAL",
                                    style: TextStyle(
                                      color: Appcolors.black,
                                      fontSize: ResponsiveInfo.isMobile(context)
                                          ? 12
                                          : 14,
                                      fontWeight: FontWeight.bold,
                                    ),
                                    maxLines: 1,
                                  ),
                                ),
                                Expanded(
                                  flex: 1,
                                  child: Stack(
                                    children: [
                                      Align(
                                        alignment: FractionalOffset.topRight,
                                        child: Text(
                                          "\$ 4.50",
                                          style: TextStyle(
                                            color: Appcolors.black,
                                            fontSize:
                                                ResponsiveInfo.isMobile(context)
                                                    ? 12
                                                    : 14,
                                            fontWeight: FontWeight.bold,
                                          ),
                                          maxLines: 1,
                                        ),
                                      )
                                    ],
                                  ),
                                )
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const OrderSummary(),
                        ),
                      );
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Container(
                        width: double.infinity,
                        height: ResponsiveInfo.isMobile(context) ? 50 : 60,
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: Appcolors.containercolor2,
                          ),
                          borderRadius:
                              const BorderRadius.all(Radius.circular(10)),
                          color: Appcolors.containercolor2,
                        ),
                        child: Stack(
                          children: [
                            Align(
                              alignment: FractionalOffset.center,
                              child: Text(
                                "Place Order",
                                style: TextStyle(
                                  fontSize: ResponsiveInfo.isMobile(context)
                                      ? 14
                                      : 17,
                                  color: Appcolors.pureWhite,
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
