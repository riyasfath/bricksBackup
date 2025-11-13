import 'package:bricksnmix/Screens/Seller/seller_login_page.dart';
import 'package:bricksnmix/Screens/auth/user_auth/login.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class UserRoleButtons extends StatelessWidget {
  const UserRoleButtons({super.key});

  @override
  Widget build(BuildContext context) {
    var screeenSize = MediaQuery.of(context).size;
    var width = screeenSize.width;
    var height = screeenSize.height;

    return Row(
      children: [
        SizedBox(
          width: width * 0.08,
        ),
        InkWell(
          onTap: () {
            Get.to(() => const SellerLoginPage());
          },
          child: Container(
            height: height * 0.055,
            width: width * 0.40,
            decoration: BoxDecoration(
              color: Appcolors.pureWhite,
              border: Border.all(
                color: Appcolors.forestGreen,
                width: 2.56,
              ),
              borderRadius: BorderRadius.circular(10),
            ),
            child: AspectRatio(
              aspectRatio: 4 / 1,
              child: Center(
                child: RichText(
                  text: const TextSpan(
                    children: [
                      TextSpan(
                        text: "Be a ",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                      TextSpan(
                        text: "Seller",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Appcolors.forestGreen,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
        SizedBox(
          width: width * 0.04,
        ),
        InkWell(
          onTap: () {
            Get.to(() => const Login());
          },
          child: Container(
            height: height * 0.055,
            width: width * 0.40,
            decoration: BoxDecoration(
              color: Appcolors.pureWhite,
              border: Border.all(
                color: Appcolors.forestGreen,
                width: 2.56,
              ),
              borderRadius: BorderRadius.circular(10),
            ),
            child: AspectRatio(
              aspectRatio: 4 / 1,
              child: Center(
                child: RichText(
                  text: const TextSpan(
                    children: [
                      TextSpan(
                        text: 'Customer ',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Appcolors.black, // Color for "Customer"
                        ),
                      ),
                      TextSpan(
                        text: 'Login',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Appcolors.forestGreen, // Color for "Login"
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
