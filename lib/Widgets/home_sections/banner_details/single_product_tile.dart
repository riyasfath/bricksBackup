import 'package:flutter/material.dart';

class SingleProductTile extends StatelessWidget {
  const SingleProductTile({super.key});

  @override
  Widget build(BuildContext context) {
    var screenSize = MediaQuery.of(context).size;
    var width = screenSize.width;
    var height = screenSize.height;
    return Container(
      height: height * 0.05,
      width: width * 0.05,
      color: Colors.red,
    );
  }
}
