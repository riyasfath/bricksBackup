import 'package:flutter/material.dart';

import '../Widgets/order_info.dart';
import '../Widgets/order_status.dart';
import '../Widgets/price_details.dart';

class OrderDetailsScreen extends StatefulWidget {
   const OrderDetailsScreen({super.key}) ;

  @override
  _OrderDetailsScreenState createState() => _OrderDetailsScreenState();
}

class _OrderDetailsScreenState extends State<OrderDetailsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            // Handle back button press
            Navigator.pop(context);
          },
        ),
        title: const Text('Orders Details',style: TextStyle(fontWeight: FontWeight.w600),),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const OrderStatus(),
              const SizedBox(height: 16),
              OrderInfo(),
              // SizedBox(height: 16),
              // ContactButtons(),
              const SizedBox(height: 16),
              PriceDetails(),
            ],
          ),
        ),
      ),
    );
  }
}
