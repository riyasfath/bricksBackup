import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

class SponseredScreen extends StatefulWidget {
  const SponseredScreen({super.key});

  @override
  State<SponseredScreen> createState() => _SponseredScreenState();
}

class _SponseredScreenState extends State<SponseredScreen> {
  final List<String> bannerImg = [
    Assets.sponseredone,
    Assets.sponseredtwo,
    Assets.sponseredthree,
  ];

  int adsCurrentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Sponsored",
          maxLines: 1,
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.bold,
            color: Appcolors.black,
          ),
          textAlign: TextAlign.center,
          textScaler: TextScaler.linear(
            MediaQuery.of(context).textScaler.scale(1.0),
          ),
        ),
        const SizedBox(height: 10),
        CarouselSlider.builder(
          itemCount: bannerImg.length,
          itemBuilder: (context, index, realIdx) {
            return InkWell(
              onTap: () {},
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 4),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      blurRadius: 3,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                clipBehavior: Clip.antiAlias,
                child: Image.asset(
                  bannerImg[index],
                  fit: BoxFit.fill,
                  width: double.infinity,
                ),
              ),
            );
          },
          options: CarouselOptions(
            height: 128,
            autoPlay: true,
            enlargeCenterPage: true,
            autoPlayCurve: Curves.easeInOut,
            viewportFraction: 1.0,
            onPageChanged: (index, reason) {
              setState(() {
                adsCurrentIndex = index;
              });
            },
          ),
        ),
        // const SizedBox(height: 8),
        // AnimatedSmoothIndicator(
        //   activeIndex: adsCurrentIndex,
        //   count: bannerImg.length,
        //   effect: const WormEffect(
        //     dotWidth: 8,
        //     dotHeight: 8,
        //     dotColor: Colors.grey,
        //     activeDotColor: Colors.black,
        //   ),
        // ),
      ],
    );
  }
}
