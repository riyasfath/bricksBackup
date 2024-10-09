import 'package:bricksnmix/generated/appColors.dart';
import 'package:flutter/material.dart';

class AllOrdersPage extends StatelessWidget {
  const AllOrdersPage({super.key});

  @override
  Widget build(BuildContext context) {
    var screeenSize = MediaQuery.of(context).size;
    var width = screeenSize.width;
    var height = screeenSize.height;
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: ListView.separated(
        itemBuilder: (context, index) {
          return Container(
            height: height * 0.2,
            width: width * width,
            decoration: BoxDecoration(
              border: Border.all(color: Appcolors.grey),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Column(
                        children: [
                          Text(
                            "Ordrer ID",
                            style: TextStyle(
                              color: Appcolors.grey,
                              fontSize: 11,
                            ),
                          ),
                          Text(
                            "#7812657",
                            style: TextStyle(
                              color: Appcolors.black,
                              fontSize: 15,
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
                        child: const Center(
                          child: Text(
                            "On Deliver",
                            style: TextStyle(
                              color: Appcolors.forestGreen,
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      )
                    ],
                  )
                ],
              ),
            ),
          );
        },
        separatorBuilder: (context, index) => Container(
          height: height * 0.02,
          color: Appcolors.transparent,
        ),
        itemCount: 3,
      ),
    );
  }
}
