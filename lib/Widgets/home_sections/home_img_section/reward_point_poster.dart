import 'package:carousel_slider/carousel_slider.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:flutter/material.dart';

class RewardPointPoster extends StatefulWidget {
  const RewardPointPoster({super.key});
  @override
  State<RewardPointPoster> createState() => _RewardPointPosterState();
}

class _RewardPointPosterState extends State<RewardPointPoster> {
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
              Assets.rewardPoingImg,
              width: MediaQuery.of(context).size.width * 0.8,
              height: MediaQuery.of(context).size.width / 4.5,
              fit: BoxFit.fitWidth,
            ),
            Image.asset(
              Assets.rewardPoingImg,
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
