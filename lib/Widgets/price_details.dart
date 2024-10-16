import 'package:bricksnmix/Widgets/price_detail_item.dart';
import 'package:flutter/material.dart';
// void main(){
//   runApp(MaterialApp(home: PriceDetails(),));
// }
class PriceDetails extends StatelessWidget {
   const PriceDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Price Details',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const Divider(),
            PriceDetailItem(title: 'Original Price', value: '\$3.20'),
            PriceDetailItem(title: 'Offer Price', value: '\$2.50'),
            PriceDetailItem(title: 'Quantity', value: '2'),
            PriceDetailItem(title: 'Delivery Charge', value: 'Free'),
            const Divider(),
            PriceDetailItem(title: 'SUB TOTAL', value: '\$5.00', isBold: true),
          ],
        ),
      ),
    );
  }
}
