import 'package:bricksnmix/generated/appColors.dart';
import 'package:flutter/material.dart';
import 'dart:async';

class AddReviewPage extends StatefulWidget {
  const AddReviewPage({super.key});

  @override
  State<AddReviewPage> createState() => _AddReviewPageState();
}

class _AddReviewPageState extends State<AddReviewPage> {
  int _selectedRating = 0;
  final TextEditingController _reviewController = TextEditingController();

  final List<String> _ratingDescriptions = [
    "Very Bad",
    "Bad",
    "Ok-Ok",
    "Good",
    "Very Good"
  ];

  String? _message; // Holds both error and success messages
  Color _messageColor = Appcolors.red; // Default color for error

  @override
  void dispose() {
    _reviewController.dispose();
    super.dispose();
  }

  void _submitReview() {
    String reviewText = _reviewController.text;

    if (_selectedRating > 0 && reviewText.isNotEmpty) {
      setState(() {
        _message = "Review submitted successfully!";
        _messageColor = Appcolors.forestGreen; // Green for success
      });

      // Simulate a delay (like submitting to an API)
      Timer(const Duration(seconds: 2), () {
        // Navigate to Home Screen after review submission
        Navigator.pushReplacementNamed(context,
            '/home'); // Adjust '/home' to your actual home screen route name
      });
    } else {
      setState(() {
        _message = "Please provide a rating and write a review!";
        _messageColor = Appcolors.red; // Red for error
      });

      // Clear the message after 2 seconds
      Timer(const Duration(seconds: 2), () {
        setState(() {
          _message = null;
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
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: List.generate(5, (index) {
                return Column(
                  children: [
                    IconButton(
                      icon: Icon(
                        Icons.star,
                        size: 40,
                        color: _selectedRating > index
                            ? Appcolors.forestGreen
                            : Appcolors.grey,
                      ),
                      onPressed: () {
                        setState(() {
                          _selectedRating = index + 1;
                        });
                      },
                    ),
                    Text(
                      _ratingDescriptions[index],
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[700],
                      ),
                    ),
                  ],
                );
              }),
            ),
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
                      fontWeight: FontWeight.bold, color: Appcolors.white),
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
