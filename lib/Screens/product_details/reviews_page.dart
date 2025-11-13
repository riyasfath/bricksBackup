import 'package:bricksnmix/Controller/RatingController.dart';
import 'package:bricksnmix/Screens/reviews/All_reviews.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:get/get.dart';

class ReviewsSection extends StatefulWidget {
  const ReviewsSection({super.key});

  @override
  State<ReviewsSection> createState() => _ReviewsSectionState();
}

class _ReviewsSectionState extends State<ReviewsSection> {
  @override
  Widget build(BuildContext context) {
    var screeenSize = MediaQuery.of(context).size;
    var height = screeenSize.height;

    final List<Map<String, dynamic>> reviews = [
      {
        'username': 'Sajidh',
        'rating': 4.5,
        'content':
            'Great product, I love it!.Quality is good but delivery was a bit slow.',
        'image': 'assets/cart_sample_img.png',
      },
      {
        'username': 'Sreekuttan',
        'rating': 4.0,
        'content': 'Quality is good but delivery was a bit slow.',
      },
      {
        'username': 'Rithu',
        'rating': 3.0,
        'content': 'Great product, I love it! Highly recommended.',
      },
      {
        'username': 'Meenu',
        'rating': 4.0,
        'content': 'I love it!',
        'image': 'assets/cart_sample_img.png',
      },
      {
        'username': 'Vinu',
        'rating': 3.0,
        'content': 'Super.',
      },
    ];

    return GetBuilder<RatingController>(
      init: RatingController(),
      builder: (controller) {
        if (controller.getReviewLoading.isTrue) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.reviewList.isEmpty) {
          return const Text("No Reviews Found");
        } else {
          return SizedBox(
            height: 100,
            child: Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: 1,
                    itemBuilder: (context, index) {
                      // final review = reviews[index];
                      final review = controller.reviewList[index];
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 9.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  review.username,
                                  style: const TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                RatingBarIndicator(
                                  rating: review.rating,
                                  itemBuilder: (context, index) => const Icon(
                                    Icons.star,
                                    color: Appcolors.forestGreen,
                                  ),
                                  itemCount: 5,
                                  itemSize: 20.0,
                                  direction: Axis.horizontal,
                                ),
                              ],
                            ),
                            // const SizedBox(height: 6),
                            // if (review['image'] != null)
                            //   Padding(
                            //     padding: const EdgeInsets.only(bottom: 8.0),
                            //     child: Image.asset(
                            //       review['image'],
                            //       width: 100,
                            //       height: 100,
                            //       fit: BoxFit.fill,
                            //     ),
                            //   ),
                            // const SizedBox(height: 6),
                            Text(
                              review.comments,
                              style: const TextStyle(
                                fontSize: 14,
                                color: Appcolors.black,
                              ),
                            ),
                            const Divider(),
                          ],
                        ),
                      );
                    },
                  ),
                ),
                InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const AllReviewsPage(),
                      ),
                    );
                  },
                  child: const Row(
                    children: [
                      Text(
                        'View All Reviews',
                        style: TextStyle(
                          fontSize: 14,
                          color: Appcolors.forestGreen,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(width: 8),
                      CircleAvatar(
                        radius: 9,
                        backgroundColor: Appcolors.forestGreen,
                        child: Icon(
                          Icons.arrow_forward,
                          color: Appcolors.white,
                          size: 16,
                        ),
                      ),
                    ],
                  ),
                )
              ],
            ),
          );
        }
      },
    );
  }
}
