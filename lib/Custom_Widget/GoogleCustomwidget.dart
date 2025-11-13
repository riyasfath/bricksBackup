import 'package:bricksnmix/generated/appColors.dart';
import 'package:flutter/material.dart';

class Googlecustomwidgett extends StatelessWidget {
  final Widget Image;
  const Googlecustomwidgett({super.key, required this.Image});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 20.0),
      child: Container(
        width: 80,
        height: 40,
        decoration: BoxDecoration(
          borderRadius: const BorderRadius.all(Radius.circular(5)),
          //color: const Color.fromARGB(255, 237, 231, 231),
          color: Appcolors.white,
          border: Border.all(
            // color: const Color.fromARGB(255, 246, 231, 231),
            color: Appcolors.white,
          ),
        ),
        child: Image,

        // child: TextFormField(

        //   decoration: InputDecoration(

        //       contentPadding: EdgeInsets.only(left: 10, top: 10),

        //       border: InputBorder.none,

        //       hintStyle: TextStyle(fontSize: 13),

        //       ),
        // ),
      ),
    );
  }
}
