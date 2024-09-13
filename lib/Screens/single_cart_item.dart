import 'package:bricksnmix/Controller/CartController.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SingleCartItem extends StatelessWidget {
  const SingleCartItem({super.key});

  @override
  Widget build(BuildContext context) {
    CartController cartController = Get.put(CartController());
    var screeenSize = MediaQuery.of(context).size;
    var width = screeenSize.width;
    var height = screeenSize.height;
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "My Cart",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Get.back();
          },
        ),
        centerTitle: false,
        actions: [
          Obx(() {
            return IconButton(
              icon: Icon(
                Icons.favorite,
                color: cartController.currentStatus.isTrue
                    ? Appcolors.red
                    : Appcolors.black,
              ),
              onPressed: () {
                cartController.changeStatus();
              },
            );
          }),
          IconButton(
            icon: const Icon(
              Icons.shopping_cart_outlined,
              color: Appcolors.forestGreen,
            ),
            onPressed: () {},
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.only(
          left: 15,
          right: 15,
          bottom: 30,
        ),
        child: Column(
          // mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Center(
                      child: Image.asset(
                        Assets.singleProductDummy,
                        height: height * 0.45,
                        width: width * width,
                        fit: BoxFit.fill,
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Cement Bags',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: Appcolors.forestGreen,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: const Text(
                            'Most sold',
                            style: TextStyle(color: Appcolors.pureWhite),
                          ),
                        ),
                      ],
                    ),
                    const Row(
                      children: [
                        const Icon(Icons.star, color: Appcolors.yellow),
                        const SizedBox(width: 4),
                        const Text(
                          '4.9',
                          style: TextStyle(fontSize: 18),
                        ),
                        const SizedBox(width: 4),
                        const Text(
                          '(374 Reviews)',
                          style: TextStyle(
                            fontSize: 18,
                            color: Appcolors.grey,
                          ),
                        ),
                      ],
                    ),
                    const Row(
                      children: [
                        Text(
                          '\$3.20',
                          style: TextStyle(
                            fontSize: 18,
                            color: Appcolors.grey,
                            decoration: TextDecoration.lineThrough,
                          ),
                        ),
                        SizedBox(width: 8),
                        Text(
                          '\$2.50',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Appcolors.black,
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: Appcolors.red,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: const Text(
                            '-30%',
                            style: TextStyle(color: Appcolors.white),
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Text(
                          'Delivery in 2-3 Days',
                          style: TextStyle(
                            fontSize: 16,
                            color: Appcolors.grey,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: height * 0.02,
                    ),
                    Container(
                      height: height * 0.14,
                      width: width * width,
                      decoration: BoxDecoration(
                          color: Appcolors.cobaltBlue,
                          borderRadius: BorderRadius.circular(7)),
                      child: const Padding(
                        padding: const EdgeInsets.only(
                          left: 10,
                          right: 10,
                          top: 5,
                          bottom: 5,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Description",
                              style: TextStyle(
                                color: Appcolors.black,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                                "Lorem ipsum dolor sit amet consectetur. Eu condimentum quisque sit posuere placerat ullamcorper at venenatis."),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(
                      height: height * 0.02,
                    ),
                    const Row(
                      children: [
                        Text(
                          "Quantity",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: height * 0.02,
                    ),
                    Row(
                      children: [
                        Container(
                          height: 38,
                          width: 90,
                          decoration: BoxDecoration(
                            color: Appcolors.darkMagenta,
                            borderRadius: BorderRadius.circular(5),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              InkWell(
                                onTap: () {
                                  cartController.decreaseCount();
                                },
                                child: Image.asset(
                                  Assets.minusSign,
                                  width: 15,
                                  height: 15,
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 16.0),
                                child: Obx(
                                  () {
                                    return Text(
                                      cartController.cartCount
                                          .toString(),
                                      style: const TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    );
                                  },
                                ),
                              ),
                              InkWell(
                                onTap: () {
                                  cartController.increaseCount();
                                },
                                child: Image.asset(
                                  Assets.plusSign,
                                  width: 15,
                                  height: 15,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.only(
          left: 15,
          right: 15,
          bottom: 15,
        ),
        child: InkWell(
          onTap: () {},
          child: Container(
            height: 50,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Appcolors.forestGreen,
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Center(
              child: Text(
                "Buy Now",
                style: TextStyle(
                  color: Appcolors.pureWhite,
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
