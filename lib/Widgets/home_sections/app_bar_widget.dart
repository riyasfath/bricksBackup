import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:flutter/material.dart';

class AppBarWidget extends StatelessWidget {
  const AppBarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    var screeenSize = MediaQuery.of(context).size;
    var width = screeenSize.width;
    var height = screeenSize.height;
    return SizedBox(
      height: height * 0.5,
      width: width * width,
      child: Row(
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
                InkWell(
                  onTap: () {
                    print("call button pressed");
                  },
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
                InkWell(
                  onTap: () {
                    print("Signin button pressed");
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
          )
        ],
      ),
    );
  }
}
