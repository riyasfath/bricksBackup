import 'package:carousel_slider/carousel_slider.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:flutter/material.dart';

class LastHomePoster extends StatefulWidget {
  const LastHomePoster({super.key});
  @override
  State<LastHomePoster> createState() => _LastHomePosterState();
}

class _LastHomePosterState extends State<LastHomePoster> {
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
              viewportFraction: 0.6,
              enlargeCenterPage: false,
            ),
            items: [
              Image.asset(
                Assets.homecategoryLastposter,
                width: MediaQuery.of(context).size.width * 0.8,
                height: MediaQuery.of(context).size.width / 3.5,
                fit: BoxFit.fitWidth,
              ),
              Image.asset(
                Assets.homecategoryscrollLastposter,
                width: MediaQuery.of(context).size.width * 0.8,
                height: MediaQuery.of(context).size.width / 3.5,
                fit: BoxFit.fitWidth,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
