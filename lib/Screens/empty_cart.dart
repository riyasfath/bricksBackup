
import 'package:flutter/material.dart';
import 'package:get/get.dart';


class EmptyCart extends StatelessWidget {
  const EmptyCart({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
        title: const Text("My Cart"),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            FocusScope.of(context).unfocus();

            Future.delayed(const Duration(milliseconds: 300), () {
              Get.back();
            });
          },
        ),
      ),

      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 50.0,top: 50),
            child: Image.asset('assets/cartttttttt-removebg-preview.png'),
          ),
          SizedBox(height: 40,),

          Padding(
            padding: const EdgeInsets.only(left: 65.0),
            child: Text("Your cart is empty!",style: TextStyle(fontSize:20, ),),
          ),

           SizedBox(height: 40,),

          Padding(
            padding: const EdgeInsets.only(left: 60.0),
            child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blueAccent, // background
                   // foregroundColor: Colors.yellow, // foreground
                ),
                onPressed: () {},
                child: Text('Shop Now',style: TextStyle(color: Colors.white),),
            ),
          )
        ],

      ),
    );
  }
}