import 'package:bricksnmix/Controller/GetStartedPageController.dart';
import 'package:bricksnmix/Screens/UserInfoScreen/UserInfoScreen.dart';
import 'package:bricksnmix/designs/ResponsiveInfo.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class GetStartedPage extends StatelessWidget {
  const GetStartedPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          const SizedBox(
            height: 35,
          ),
          Expanded(
            flex: 1,
            child: Center(
              child: Padding(
                padding:
                    EdgeInsets.all(ResponsiveInfo.isMobile(context) ? 20 : 25),
                child: Center(
                  child: Image.asset(
                    Assets.assetsWelcom,
                    width: double.infinity,
                    height: MediaQuery.of(context).size.width / 1.7,
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Stack(
              children: [
                Align(
                  alignment: FractionalOffset.topCenter,
                  child: SizedBox(
                    width: double.infinity,
                    height: double.infinity,
                    child: ColorFiltered(
                      colorFilter: const ColorFilter.mode(
                        Appcolors.forestGreen,
                        BlendMode.srcIn,
                      ),
                      child: Image.asset(
                        Assets.assetsOrangebg,
                        width: double.infinity,
                        height: double.infinity,
                        fit: BoxFit.fill,
                      ),
                    ),
                  ),
                ),
                Align(
                  alignment: FractionalOffset.topLeft,
                  child: Padding(
                    padding: const EdgeInsets.only(
                      top: 10,
                      left: 35,
                      right: 25,
                      bottom: 10,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(
                          height: 45,
                        ),
                        Text(
                          "\nGet\nStarted",
                          style: TextStyle(
                              fontSize:
                                  ResponsiveInfo.isMobile(context) ? 30 : 36,
                              color: Appcolors.pureWhite,
                              fontWeight: FontWeight.bold),
                        ),
                        Text(
                          "Get Started as seller or \n a customer",
                          style: TextStyle(
                            fontSize:
                                ResponsiveInfo.isMobile(context) ? 14 : 15,
                            color: Appcolors.pureWhite,
                            fontWeight: FontWeight.normal,
                          ),
                        ),
                        const SizedBox(
                          height: 25,
                        ),
                        GetBuilder(
                          init: Getstartedpagecontroller(),
                          builder: (controller) {
                            return Stack(
                              alignment: Alignment.center,
                              children: [
                                InkWell(
                                  onTap: () {
                                    controller.onButtonPressed();
                                  },
                                  child: Container(
                                    height: 50,
                                    width: double.infinity,
                                    decoration: BoxDecoration(
                                      color: Appcolors.white,
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: Center(
                                      child: Obx(() {
                                        return controller.buttonLoading.isTrue
                                            ? const CircularProgressIndicator()
                                            : Text(
                                                "Get Started",
                                                style: TextStyle(
                                                  color: controller
                                                          .buttonLoading.isTrue
                                                      ? Appcolors.white
                                                      : Appcolors.forestGreen,
                                                  fontSize: 17,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              );
                                      }),
                                    ),
                                  ),
                                ),
                                Obx(() {
                                  if (controller.buttonLoading.isTrue) {
                                    return const CircularProgressIndicator();
                                  } else {
                                    return const SizedBox.shrink();
                                  }
                                })
                              ],
                            );
                          },
                        ),
                        const SizedBox(
                          height: 35,
                        ),
                        const Center(
                          child: Text(
                            "BricknMix",
                            style: TextStyle(
                              fontSize: 12,
                              color: Appcolors.pureWhite,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
