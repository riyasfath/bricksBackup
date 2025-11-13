import 'package:bricksnmix/Screens/auth/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  _OnboardingScreenState createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: PageView(
              controller: _pageController,
              children: [
                _buildOnboardingPage("Welcome", "This is page 1"),
                _buildOnboardingPage("Explore", "This is page 2"),
                _buildOnboardingPage("Get Started", "This is page 3"),
              ],
            ),
          ),
          // Smooth Page Indicator below the PageView
          Padding(
            padding: const EdgeInsets.only(bottom: 20.0),
            child: SmoothPageIndicator(
              controller: _pageController,
              count: 3, // Total number of pages
              effect: WormEffect(), // Animation effect
            ),
          ),
          ElevatedButton(
            onPressed: () {
              _pageController.nextPage(
                duration: Duration(milliseconds: 500),
                curve: Curves.ease,
              );
            },
            child: Text("Next"),
          ),
        ],
      ),
    );
  }

  Widget _buildOnboardingPage(String title, String description) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          InkWell(
              onTap: () {
                Get.to(() => const SplashScreen());
              },
              child: Text(title,
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold))),
          SizedBox(height: 10),
          Text(description, textAlign: TextAlign.center),
        ],
      ),
    );
  }
}
