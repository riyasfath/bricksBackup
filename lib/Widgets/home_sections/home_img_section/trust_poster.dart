import 'package:carousel_slider/carousel_slider.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:flutter/material.dart';

class TrustPoster extends StatefulWidget {
  const TrustPoster({super.key});
  @override
  State<TrustPoster> createState() => _TrustPosterState();
}

class _TrustPosterState extends State<TrustPoster> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CarouselSlider(
          options: CarouselOptions(
            height: MediaQuery.of(context).size.width / 2,
            autoPlay: true,
            viewportFraction: 0.6,
            enlargeCenterPage: false,
          ),
          items: [
            Image.asset(
              Assets.trustImg,
              width: MediaQuery.of(context).size.width * 0.8,
              height: MediaQuery.of(context).size.width / 2,
              fit: BoxFit.fill,
            ),
            Image.asset(
              Assets.trustImg,
              width: MediaQuery.of(context).size.width * 0.8,
              height: MediaQuery.of(context).size.width / 2,
              fit: BoxFit.fill,
            ),
          ],
        ),
      ],
    );
  }
}
