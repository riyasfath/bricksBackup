import 'package:carousel_slider/carousel_slider.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:flutter/material.dart';

class ExtraPercentagePoster extends StatefulWidget {
  const ExtraPercentagePoster({super.key});
  @override
  State<ExtraPercentagePoster> createState() => _ExtraPercentagePosterState();
}

class _ExtraPercentagePosterState extends State<ExtraPercentagePoster> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CarouselSlider(
          options: CarouselOptions(
            height: MediaQuery.of(context).size.width / 4.5,
            autoPlay: true,
            viewportFraction: 0.6,
            enlargeCenterPage: false,
          ),
          items: [
            Image.asset(
              Assets.extraPercentageImg,
              width: MediaQuery.of(context).size.width * 0.8,
              height: MediaQuery.of(context).size.width / 4.5,
              fit: BoxFit.fitWidth,
            ),
            Image.asset(
              Assets.extraPercentageImg,
              width: MediaQuery.of(context).size.width * 0.8,
              height: MediaQuery.of(context).size.width / 4.5,
              fit: BoxFit.fitWidth,
            ),
          ],
        ),
      ],
    );
  }
}
