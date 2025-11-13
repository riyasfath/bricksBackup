import 'package:bricksnmix/Controller/RatingController.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:get/get.dart';

class AllReviewsPage extends StatelessWidget {
  // final List<Map<String, dynamic>> reviews;

  const AllReviewsPage({super.key});

  Future<void> _loadData() async {
    await Future.delayed(const Duration(seconds: 3));
  }

  @override
  Widget build(BuildContext context) {
    final RatingController ratingController = Get.find<RatingController>();
    final review = ratingController.reviewList;
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'All Reviews',
          style: TextStyle(fontWeight: FontWeight.bold, color: Appcolors.black),
        ),
      ),
      body: FutureBuilder(
        future: _loadData(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          } else {
            return Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              child: ListView.builder(
                itemCount: ratingController.reviewList.length,
                itemBuilder: (context, index) {
                  final review = ratingController.reviewList[index];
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
                        const SizedBox(height: 6),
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
            );
          }
        },
      ),
    );
  }
}
