import 'package:bricksnmix/Controller/RatingController.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:get/get.dart';
import 'dart:async';

class AddReviewPage extends StatefulWidget {
  final int productId;
  const AddReviewPage({super.key, required this.productId});

  @override
  State<AddReviewPage> createState() => _AddReviewPageState();
}

class _AddReviewPageState extends State<AddReviewPage> {
  double _selectedRating = 0.0; // Update to double

  final TextEditingController _reviewController = TextEditingController();
  final RatingController ratingController = Get.put(RatingController());

  final List<String> _ratingDescriptions = [
    "Very Bad",
    "Bad",
    "Ok-Ok",
    "Good",
    "Very Good"
  ];

  String? _message;
  Color _messageColor = Appcolors.red;

  void _onRatingPressed(double rating) {
    print(rating);
    setState(() {
      _selectedRating = rating;
    });
  }

  @override
  void dispose() {
    _reviewController.dispose();
    super.dispose();
  }

  void _submitReview() {
    String reviewText = _reviewController.text;
    double rating = _selectedRating;

    print("rating ==> $rating");
    print("review text ==> $reviewText");

    if (_selectedRating > 0 && reviewText.isNotEmpty) {

      ratingController.addReview(widget.productId, rating, reviewText);

      // WidgetsBinding.instance.addPostFrameCallback((_) {
      //   setState(() {
      //     _message = "Review submitted successfully!";
      //     _messageColor = Appcolors.forestGreen;
      //   });
      // });

      // Timer(const Duration(seconds: 1), () {
      //   Get.to(() => const HomeScreen());
      // });
    } else {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        setState(() {
          _message = "Please provide a rating and write a review!";
          _messageColor = Appcolors.red; // Red for error
        });
      });

      // Clear the message after 2 seconds
      Timer(const Duration(seconds: 2), () {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          setState(() {
            _message = null;
          });
        });
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        title: const Text(
          "Add Review",
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "How would you rate this product",
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
                color: Appcolors.black,
              ),
            ),
            const SizedBox(height: 8),

            // --------

            RatingBar.builder(
              initialRating: 2,
              minRating: 1,
              direction: Axis.horizontal,
              allowHalfRating: true,
              itemCount: 5,
              itemBuilder: (context, _) => const Icon(
                Icons.star,
                color: Appcolors.forestGreen,
              ),
              onRatingUpdate: (rating) {
                _selectedRating = rating;
              },
            ),

            // Row(
            //   mainAxisAlignment: MainAxisAlignment.start,
            //   children: List.generate(5, (index) {
            //     double currentRating = index + 1.0;

            //     return Column(
            //       children: [
            //         IconButton(
            //           icon: Icon(
            //             Icons.star,
            //             size: 40,
            //             color: _selectedRating >= currentRating
            //                 ? Appcolors.forestGreen
            //                 : _selectedRating >= currentRating - 0.5
            //                     ? Appcolors.forestGreen
            //                         .withOpacity(0.5) // Half-filled color
            //                     : Appcolors.grey,
            //           ),
            //           onPressed: () => _onRatingPressed(currentRating - 0.5),
            //         ),
            //         Text(
            //           _ratingDescriptions[index],
            //           style: TextStyle(
            //             fontSize: 14,
            //             color: Colors.grey[700],
            //           ),
            //         ),
            //       ],
            //     );
            //   }),
            // ),

            // --------
            const SizedBox(height: 20),
            const Divider(
              color: Appcolors.grey,
            ),
            const SizedBox(height: 20),
            const Text(
              "Write a Review",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Appcolors.black,
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _reviewController,
              maxLines: 5,
              decoration: const InputDecoration(
                hintText: "Write your review here...",
                border: OutlineInputBorder(),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Appcolors.grey),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide:
                      BorderSide(color: Appcolors.forestGreen, width: 2.0),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Center(
              child: ElevatedButton(
                onPressed: _submitReview,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Appcolors.forestGreen,
                  shape: const RoundedRectangleBorder(),
                ),
                child: const Text(
                  "Add Review",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Appcolors.white,
                  ),
                ),
              ),
            ),
            if (_message != null)
              Padding(
                padding: const EdgeInsets.only(top: 10),
                child: Center(
                  child: Text(
                    _message!,
                    style: TextStyle(
                      color: _messageColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
