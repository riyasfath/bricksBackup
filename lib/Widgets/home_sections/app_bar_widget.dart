import 'package:bricksnmix/Screens/auth/login.dart';
import 'package:flutter/material.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:flutter/services.dart';

class AppBarWidget extends StatefulWidget {
  final Function(bool)? onExpandToggle; // Callback for toggling expansion

  const AppBarWidget({super.key, this.onExpandToggle});

  @override
  State<AppBarWidget> createState() => _AppBarWidgetState();
}

class _AppBarWidgetState extends State<AppBarWidget> {
  bool isExpanded = false;

  void toggleContainer() {
    HapticFeedback.vibrate();

    setState(() {
      isExpanded = !isExpanded;
    });

    // Notify the Dashboard about the expansion
    if (widget.onExpandToggle != null) {
      widget.onExpandToggle!(isExpanded);
    }
  }

  @override
  Widget build(BuildContext context) {
    var screenSize = MediaQuery.of(context).size;
    var width = screenSize.width;
    var height = screenSize.height;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const CircleAvatar(
          foregroundImage: AssetImage(
            Assets.assetsBricksnmixlogo,
          ),
        ),
        SizedBox(
          width: width * 0.4,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Call Button
              InkWell(
                onTap: toggleContainer,
                child: Container(
                  height: height * 0.05,
                  width: width * 0.13,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      width: 2,
                      color: Appcolors.forestGreen,
                      style: BorderStyle.solid,
                    ),
                  ),
                  child: Image.asset(
                    Assets.homeCallIcon,
                    height: 20,
                    width: 20,
                  ),
                ),
              ),
              // Sign in Button
              InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const Login(),
                    ),
                  );
                },
                child: Container(
                  height: height * 0.05,
                  width: width * 0.24,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      width: 2,
                      color: Appcolors.forestGreen,
                      style: BorderStyle.solid,
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Image.asset(
                        Assets.homeSigninIcon,
                        height: 20,
                        width: 20,
                      ),
                      const Text(
                        "SIGN IN",
                        style: TextStyle(
                          color: Appcolors.forestGreen,
                          fontWeight: FontWeight.bold,
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
