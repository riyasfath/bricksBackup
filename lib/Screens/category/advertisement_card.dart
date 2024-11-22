import 'package:bricksnmix/designs/ResponsiveInfo.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:flutter/material.dart';

class AdvertisementCard extends StatefulWidget {
  const AdvertisementCard({super.key});

  @override
  State<AdvertisementCard> createState() => _AdvertisementCardState();
}

class _AdvertisementCardState extends State<AdvertisementCard> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<Map<String, String>> sliderItems = [
    {
      "title": "TMT Steel Bars",
      "subtitle": "Fe 550 Grade",
      "price": "\$6.70",
      "image": Assets.homecategoryMetalimage,
    },
    {
      "title": "Cement Bags",
      "subtitle": "Top-Grade Quality",
      "price": "\$5.50",
      "image": Assets.homecategoryMetalimage,
    },
    {
      "title": "Bricks",
      "subtitle": "Durable and Affordable",
      "price": "\$0.20",
      "image": Assets.homecategoryMetalimage,
    },
  ];

  @override
  Widget build(BuildContext context) {
    var screenSize = MediaQuery.of(context).size;
    var width = screenSize.width;
    var height = screenSize.height;
    return Column(
      children: [
        SizedBox(
          height: 130,
          child: PageView.builder(
            controller: _pageController,
            onPageChanged: (index) {
              setState(() {
                _currentPage = index;
              });
            },
            itemCount: sliderItems.length,
            itemBuilder: (context, index) {
              final item = sliderItems[index];
              return Padding(
                padding: const EdgeInsets.all(10.0),
                child: Container(
                  decoration: BoxDecoration(
                    color: Appcolors.pinkcontainer,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              item["title"]!,
                              style: TextStyle(
                                color: Appcolors.black,
                                fontWeight: FontWeight.bold,
                                fontSize:
                                    ResponsiveInfo.isMobile(context) ? 16 : 19,
                              ),
                            ),
                            Text(
                              item["subtitle"]!,
                              style: TextStyle(
                                color: Appcolors.textGrey,
                                fontWeight: FontWeight.bold,
                                fontSize:
                                    ResponsiveInfo.isMobile(context) ? 12 : 14,
                              ),
                            ),
                            SizedBox(height: height * 0.01),
                            Text(
                              'Starting from',
                              style: TextStyle(
                                color: Appcolors.pinktext,
                                fontWeight: FontWeight.bold,
                                fontSize:
                                    ResponsiveInfo.isMobile(context) ? 12 : 13,
                              ),
                            ),
                            Text(
                              item["price"]!,
                              style: TextStyle(
                                color: Appcolors.black,
                                fontSize:
                                    ResponsiveInfo.isMobile(context) ? 16 : 19,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                          child: Image.asset(item["image"]!,
                              height: 100, width: 200, fit: BoxFit.fill)),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            sliderItems.length,
            (index) => Container(
              margin: const EdgeInsets.symmetric(horizontal: 4),
              width: _currentPage == index ? 12 : 8,
              height: 8,
              decoration: BoxDecoration(
                color: _currentPage == index
                    ? Appcolors.black
                    : Appcolors.textGrey,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
