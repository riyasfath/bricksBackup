import 'package:bricksnmix/generated/appColors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CouponsScreen extends StatefulWidget {
  const CouponsScreen({super.key});

  @override
  State<CouponsScreen> createState() => _CouponsScreenState();
}

class _CouponsScreenState extends State<CouponsScreen> {
  final List<String> coupons =
      List.generate(8, (index) => "Extra 15 % off on Acc Cement");

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Appcolors.pureWhite,
      appBar: AppBar(
        title: const Text(
          "Coupons",
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Appcolors.black,
          ),
        ),
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            color: Appcolors.black,
          ),
          onPressed: () {
            Get.back();
          },
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView.builder(
          itemCount: coupons.length,
          itemBuilder: (context, index) {
            return Card(
              color: Appcolors.pureWhite,
              margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
                side: BorderSide(color: Colors.grey.shade300),
              ),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          coupons[index],
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w900,
                            color: Appcolors.forestGreen,
                          ),
                        ),
                        const Text(
                          "Valid till 01 Mar 2025",
                          style:
                              TextStyle(fontSize: 12, color: Appcolors.black),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    const Row(
                      children: [
                        Flexible(
                          child: Text(
                            "Extra 15 % off on Acc Cement (Valid till 12:30 PM, 01 March)",
                            style:
                                TextStyle(fontSize: 10, color: Appcolors.black),
                          ),
                        ),
                        Text(
                          "View T&C",
                          style: TextStyle(
                            fontSize: 12,
                            color: Appcolors.darkBlue,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
