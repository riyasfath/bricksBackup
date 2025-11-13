import 'package:bricksnmix/Controller/StepperController.dart';
import 'package:bricksnmix/Screens/OrderFlow/order_summary.dart';
import 'package:bricksnmix/Screens/cart/empty_cart.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class StepperPage extends StatelessWidget {
  final StepperController _stepperController = Get.put(StepperController());

  StepperPage({super.key});

  // Function to get the app bar title based on the current step
  String _getAppBarTitle(int currentStep) {
    switch (currentStep) {
      case 0:
        return "Address";
      case 1:
        return "Order Summary";
      case 2:
        return "Payment";
      default:
        return "Address";
    }
  }

  @override
  Widget build(BuildContext context) {
    print("-------------- stepper class ---------");
    return Scaffold(
      appBar: AppBar(
        title: Obx(
          () => Text(
            _getAppBarTitle(_stepperController.currentStep.value),
          ),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            if (_stepperController.currentStep.value > 0) {
              // Move to the previous step if the current step is greater than 0
              _stepperController.previousStep();
            } else {
              // Navigate back if the user is on the first step
              Get.back();
            }
          },
        ),
      ),
      body: Obx(
        () {
          return Theme(
            data: Theme.of(context).copyWith(
              colorScheme: const ColorScheme.light(
                primary: Colors.green,
              ),
            ),
            child: Column(
              children: [
                Expanded(
                  child: Stepper(
                    type: StepperType.horizontal,
                    currentStep: _stepperController.currentStep.value,
                    onStepContinue: _stepperController.nextStep,
                    onStepCancel: _stepperController.previousStep,
                    controlsBuilder:
                        (BuildContext context, ControlsDetails details) {
                      return Container(); // This removes the default buttons
                    },
                    steps: [
                      Step(
                        title: const Text("Address"),
                        content: const EmptyCart(),
                        isActive: _stepperController.currentStep.value >= 0,
                        state: _stepperController.currentStep.value > 0
                            ? StepState.complete
                            : StepState.indexed,
                      ),
                      Step(
                        title: const Text("Checkout"),
                        content: const OrderSummary(),
                        isActive: _stepperController.currentStep.value >= 1,
                        state: _stepperController.currentStep.value > 1
                            ? StepState.complete
                            : StepState.indexed,
                      ),
                      Step(
                        title: const Text("Payment"),
                        content: const Text("payment page"),
                        isActive: _stepperController.currentStep.value >= 2,
                        state: _stepperController.currentStep.value == 2
                            ? StepState.complete
                            : StepState.indexed,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
