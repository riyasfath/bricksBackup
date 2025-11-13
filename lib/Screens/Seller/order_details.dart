import 'package:bricksnmix/Widgets/Base_App_Bar.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:flutter/material.dart';

class OrderDetails extends StatelessWidget {
  const OrderDetails({super.key});

  @override
  Widget build(BuildContext context) {
    var screeenSize = MediaQuery.of(context).size;
    var width = screeenSize.width;
    var height = screeenSize.height;
    return Scaffold(
      appBar: BaseAppBar(
        appBar: AppBar(),
        title: const Text(
          "Orders",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerResult: false,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            color: Appcolors.headerLineColor,
            height: 1,
            width: double.infinity,
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(
                left: 15,
                top: 20,
                right: 15,
                bottom: 20,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        flex: 3,
                        child: Container(
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: Appcolors.black,
                            ),
                            borderRadius:
                                const BorderRadius.all(Radius.circular(10)),
                            color: Appcolors.pureWhite,
                          ),
                          width: double.infinity,
                          height: height * 0.06,
                          child: const TextField(
                            style: TextStyle(fontSize: 16),
                            decoration: InputDecoration(
                              suffixIcon: Icon(
                                Icons.search,
                                size: 25,
                                color: Appcolors.black,
                              ),
                              border: InputBorder.none,
                              hintText: '\t Search..',
                            ),
                          ),
                        ),
                      ),
                      SizedBox(
                        width: width * 0.035,
                      ),
                      Stack(
                        children: [
                          Align(
                            alignment: FractionalOffset.center,
                            child: Container(
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: Appcolors.black,
                                ),
                                borderRadius:
                                    const BorderRadius.all(Radius.circular(10)),
                                color: Appcolors.pureWhite,
                              ),
                              width: width * 0.13,
                              height: height * 0.06,
                              child: Image.asset(
                                Assets.searchSettingsIcon,
                                width: width * 0.05,
                                height: height * 0.05,
                              ),
                            ),
                          )
                        ],
                      ),
                    ],
                  ),
                  SizedBox(
                    height: height * 0.03,
                  ),
                  Expanded(
                    child: ListView.separated(
                      separatorBuilder: (context, index) => Container(
                        height: 20.0,
                        color: Appcolors.transparent,
                      ),
                      itemCount: 3,
                      itemBuilder: (context, index) {
                        return Container(
                          height: height * 0.14,
                          width: width * width,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              width: 1,
                              color: Appcolors.grey,
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Image.asset(
                                Assets.orderDummyImg,
                                width: width * 0.2,
                                height: height * 0.1,
                              ),
                              const Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Cement Bags (50 KG)",
                                    style: TextStyle(
                                      fontSize: 17,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text(
                                    "Quantity - 5",
                                    style: TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text(
                                    "Order from: Ernakulam",
                                    style: TextStyle(fontSize: 15),
                                  )
                                ],
                              ),
                              Image.asset(
                                Assets.rightArrowImg,
                                width: width * 0.20,
                                height: height * 0.1,
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
