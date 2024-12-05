import 'package:carousel_slider/carousel_slider.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:flutter/material.dart';

class HomePoster extends StatefulWidget {
  const HomePoster({super.key});
  @override
  State<HomePoster> createState() => _HomePosterState();
}

class _HomePosterState extends State<HomePoster> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        children: [
          CarouselSlider(
            options: CarouselOptions(
              height: MediaQuery.of(context).size.width / 3.5,
              autoPlay: true,
              viewportFraction: 0.7,
              enlargeCenterPage: false,
            ),
            items: [
              Image.asset(
                Assets.homecategoryHirenow,
                width: MediaQuery.of(context).size.width * 0.8,
                height: MediaQuery.of(context).size.width / 3.5,
                fit: BoxFit.fitWidth,
              ),
              Image.asset(
                Assets.homecategoryRewardpoints,
                width: MediaQuery.of(context).size.width * 0.8,
                height: MediaQuery.of(context).size.width / 3.5,
                fit: BoxFit.fitHeight,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
