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
        title: Text('Wishlist'),
        actions: [
          IconButton(
            icon: Icon(Icons.search),
            onPressed: () {},
          ),
        ],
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

  HotelCard({required this.hotel});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Container(
        height: 150,
        width: 330,
        decoration: BoxDecoration(
            color: Colors.white,
            // border: Border.all(color: Colors.black),
            borderRadius: BorderRadius.circular(10)),
        child: Padding(
          padding: const EdgeInsets.all(5.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.asset(
                "assets/welcom.png",
                width: 50,
                height: 50,
              ),
              // Image.network(
              //  // hotel.imageUrl,
              //   width: 80,
              //   height: 80,
              //   fit: BoxFit.cover,
              // ),
              SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      hotel.name,
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 5),
                    Text(hotel.location),
                    SizedBox(height: 5),
                    // Text('IDR ${hotel.price.toString()}'),
                  ],
                ),
              ),
              Column(
                children: [
                  IconButton(
                    icon: Icon(Icons.delete),
                    onPressed: () {
                      // Handle delete action
                    },
                  ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                    ),
                    onPressed: () {
                      // Handle book action
                    },
                    child: Text(
                      'Add to cart',
                      style: TextStyle(color: Colors.white),
                    ),
                  )
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
