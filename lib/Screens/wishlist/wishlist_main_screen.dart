import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:flutter/material.dart';

class WishlistMainScreen extends StatelessWidget {
  WishlistMainScreen({super.key});
  final List<Hotel> hotels = [
    Hotel(
      name: 'Omah Manis',
      location: 'Bantul, Yogyakarta',
      price: 215000,
      imageUrl: 'assets/welcom.png',
    ),
    Hotel(
      name: 'Rinjani Villa',
      location: 'Sembalun, Lombok',
      price: 500000,
      imageUrl: 'assets/welcom.png',
    ),
    Hotel(
      name: 'Double Tree Villa',
      location: 'Batu, Malang',
      price: 375000,
      imageUrl: 'assets/welcom.png',
    ),
    Hotel(
      name: 'Blue Sky Hotel',
      location: 'Mandalika, Lombok Tengah',
      price: 284000,
      imageUrl: 'assets/welcom.png',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 175, 211, 176),
      appBar: AppBar(
        title: const Text(
          'Wishlist',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        centerTitle: false,
      ),
      body: ListView.builder(
        itemCount: hotels.length,
        itemBuilder: (context, index) {
          final hotel = hotels[index];
          return HotelCard(hotel: hotel);
        },
      ),
    );
  }
}

class Hotel {
  final String name;
  final String location;
  final int price;
  final String imageUrl;

  Hotel({
    required this.name,
    required this.location,
    required this.price,
    required this.imageUrl,
  });
}

class HotelCard extends StatelessWidget {
  final Hotel hotel;

  const HotelCard({super.key, required this.hotel});

  @override
  Widget build(BuildContext context) {
    var screenSize = MediaQuery.of(context).size;
    var width = screenSize.width;
    var height = screenSize.height;
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Container(
        height: height * 0.19,
        width: double.infinity,
        decoration: BoxDecoration(
          color: Appcolors.pureWhite,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Padding(
          padding: const EdgeInsets.all(5.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Image.asset(
              //   "assets/welcom.png",
              //   width: 50,
              //   height: 50,
              // ),
              SizedBox(
                height: double.infinity,
                width: width * 0.35,
                child: Image.asset(
                  Assets.cartSampleImg,
                  height: 100,
                  width: 100,
                  fit: BoxFit.fill,
                ),
              ),
              SizedBox(width: width * 0.01),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      hotel.name,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: height * 0.01),
                    Text(
                      hotel.location,
                      style: const TextStyle(
                        fontSize: 14,
                      ),
                    ),
                    SizedBox(height: height * 0.02),
                    // Text('IDR ${hotel.price.toString()}'),

                    InkWell(
                      onTap: () {
                        print("add to cart button pressed");
                      },
                      child: Container(
                        height: height * 0.053,
                        width: width * 0.3,
                        decoration: BoxDecoration(
                          color: Appcolors.forestGreen,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Center(
                          child: Text(
                            "Add To Cart",
                            style: TextStyle(
                              color: Appcolors.pureWhite,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Column(
                children: [
                  IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: () {
                      print("delete button pressed");
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
