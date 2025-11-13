import 'package:bricksnmix/generated/appColors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: Text(
          "About".tr,
          style: TextStyle(color: Appcolors.black, fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Get to know about Bricksnmix",
              style: TextStyle(
                color: Appcolors.black,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              "Bricksnmix is a user-friendly e-commerce platform designed to simplify the purchase of construction materials like cement, TMT steel, and bricks. Whether you're building a house, renovating a property, or sourcing materials for a large-scale project.",
              style: TextStyle(fontSize: 14, color: Appcolors.textGrey),
            ),
            const SizedBox(height: 10),

            // Section: Client Reviews
            // const Text(
            //   "Our Client Review",
            //   style: TextStyle(
            //     color: Appcolors.black,
            //     fontSize: 18,
            //     fontWeight: FontWeight.bold,
            //   ),
            // ),
            const SizedBox(height: 5),
            // List of client reviews
            // Column(
            //   children: [
            //     clientReviewWidget(
            //       "Anu",
            //       4,
            //       "The quality of cement provided was excellent, and it helped in completing our construction with a solid foundation.",
            //     ),
            //     clientReviewWidget(
            //       "Achu",
            //       5,
            //       "The bricks were durable and of premium quality. They perfectly matched the construction requirements.",
            //     ),
            //     clientReviewWidget(
            //       "Ammu",
            //       3,
            //       "The cement was good, but the delivery was delayed by a day, which caused some inconvenience in scheduling.",
            //     ),
            //   ],
            // ),
            const SizedBox(height: 10),

            // Section: Leadership
            const Text(
              "Our Leadership",
              style: TextStyle(
                color: Appcolors.black,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                leadershipWidget(
                  "assets/images/placeholder.png",
                  "BricksnMix",
                ),
                leadershipWidget(
                  "assets/images/images.jpeg",
                  "Pokak",
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Widget for displaying a single client review
  Widget clientReviewWidget(String name, int rating, String review) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            name,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Appcolors.black,
            ),
          ),
          const SizedBox(height: 4),
          // Review text
          Text(
            review,
            style: const TextStyle(
              fontSize: 14,
              color: Appcolors.textGrey,
            ),
          ),
          const SizedBox(height: 4),

          Row(
            children: List.generate(5, (index) {
              return Icon(
                Icons.star,
                size: 16,
                color: index < rating ? Colors.amber : Appcolors.grey,
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget leadershipWidget(
    String imageUrl,
    String name,
  ) {
    return Column(
      children: [
        Container(
          width: 100,
          height: 100,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Appcolors.grey),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Center(
                child: Container(
                  width: 100,
                  height: 70,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(imageUrl),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                name,
                style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Appcolors.black),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
