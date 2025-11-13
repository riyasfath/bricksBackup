import 'package:flutter/material.dart';

class AnimatedMessage extends StatelessWidget {
  final bool isVisible;
  const AnimatedMessage({super.key, required this.isVisible});

  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
      opacity: isVisible ? 1.0 : 0.0,
      duration: const Duration(seconds: 5),
      child: Center(
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 5,
          ),
          decoration: BoxDecoration(
            color: Colors.red, // Replace with Appcolors.red if defined
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Text(
            'Please tick the check box and enter details',
            style: TextStyle(
              color:
                  Colors.white, // Replace with Appcolors.pureWhite if defined
              fontWeight: FontWeight.w900,
              fontSize: 12,
            ),
          ),
        ),
      ),
    );
  }
}
