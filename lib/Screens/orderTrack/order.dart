import 'package:bricksnmix/generated/appColors.dart';
import 'package:flutter/material.dart';

class OrderTrack extends StatefulWidget {
  const OrderTrack({super.key});

  @override
  State<OrderTrack> createState() => _OrderTrackState();
}

class _OrderTrackState extends State<OrderTrack> {
  int currentStep = 0;

  @override
  Widget build(BuildContext context) {
    var screenSize = MediaQuery.of(context).size;
    var width = screenSize.width;
    return Container(
      padding: EdgeInsets.all(width * 0.04),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 35),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: _buildStepIndicators(),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: _buildStepLabels(),
          ),
        ],
      ),
    );
  }

  // Method to build the step indicators (circles and connecting lines)
  List<Widget> _buildStepIndicators() {
    List<String> steps = ['Processing', 'Picking', 'Shipping', 'Delivered'];

    return List.generate(
      steps.length,
      (index) {
        bool isActive = currentStep >= index;

        return Expanded(
          child: Row(
            children: [
              Container(
                height: 30,
                width: 30,
                decoration: BoxDecoration(
                  color: isActive ? Appcolors.lightblue : Appcolors.grey,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Icon(
                    isActive ? Icons.check : Icons.circle,
                    color: Appcolors.white,
                    size: 20,
                  ),
                ),
              ),
              if (index != steps.length - 1)
                Expanded(
                  child: Container(
                    height: 2,
                    color: isActive ? Appcolors.lightblue : Appcolors.grey,
                  ),
                ),
            ],
          ),
        );
      },
    );
  }

  // Method to build the step labels (texts)
  List<Widget> _buildStepLabels() {
    List<String> steps = ['Processing', 'Picking', 'Shipping', 'Delivered'];

    return List.generate(
      steps.length,
      (index) {
        bool isActive = currentStep >= index;

        return Expanded(
          child: Text(
            steps[index],
            textAlign: TextAlign.center,
            style: TextStyle(
              color: isActive ? Appcolors.lightblue : Appcolors.grey,
              fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        );
      },
    );
  }
}
