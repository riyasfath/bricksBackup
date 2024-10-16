import 'package:flutter/material.dart';

class OrderInfo extends StatelessWidget {
   const OrderInfo({super.key}) ;

   @override
   Widget build(BuildContext context) {
     return Card(
       elevation: 4,
       child: Padding(
         padding: const EdgeInsets.all(16.0),
         child: Column(
           crossAxisAlignment: CrossAxisAlignment.start,
           children: [
             const Row(
               mainAxisAlignment: MainAxisAlignment.spaceBetween,
               children: [
                 Text('Order Id: 12347576585AF'),
                 Text("sub Total:\$ 5.00",style: TextStyle(fontWeight: FontWeight.bold),),
               ],
             ),
             const SizedBox(height: 8),
             Row(
               children: [
                 Image.asset(
                   'assets/homecategory/cementbag.png',
                   width: 60,
                   height: 60,
                 ),
                 const SizedBox(width: 16),
                 const Column(
                   crossAxisAlignment: CrossAxisAlignment.start,
                   children: [
                     Text(
                       'Cement Bags',
                       style: TextStyle(fontWeight: FontWeight.bold),
                     ),
                     Text('25 KG'),
                     Text('Quantity - 2'),
                     Text(
                       '\$2.50',
                       style: TextStyle(
                           fontWeight: FontWeight.bold, fontSize: 16),
                     ),
                   ],
                 ),
               ],
             ),
             const SizedBox(height: 16),
             const Row(
               children: [
                 Text('Expected Delivery:',style: TextStyle(fontWeight: FontWeight.bold),),
                 SizedBox(width: 10,),
                 Text("14th April 2024")
               ],
             ),
             const SizedBox(height: 8),
             const Text(
               'Adam Johns\nHouse Name\nPlace, District, State\n682352\n9876543210',
               style: TextStyle(height: 1.5),
             ),
             const Divider(),
             const SizedBox(height: 8),
             const Text('Mode of Payment: COD',style: TextStyle(fontWeight: FontWeight.bold),),
             const Divider(),
             Row(
               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
               children: [
                 ElevatedButton.icon(
                   icon: const Icon(Icons.contact_support,color: Colors.blue,),
                   label: const Text('Contact Us',style:TextStyle(color: Colors.blue),),
                   onPressed: () {
                     // Handle contact us button press
                   },
                 ),
                 ElevatedButton(
                   style: ElevatedButton.styleFrom(backgroundColor: const Color(0xff05BF02),
                   shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))),
                   
                   child: const Text('Cancel',style: TextStyle(color: Colors.white),),
                   
                   onPressed: () {
                     // Handle cancel button press
                   },
                 ),
               ],
             )
           ],
         ),
       ),
     );
   }
}
