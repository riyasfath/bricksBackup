import 'package:bricksnmix/generated/assets.dart';
import 'package:flutter/material.dart';

class AppBarWidget extends StatelessWidget {
  const AppBarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    var screeenSize = MediaQuery.of(context).size;
    var width = screeenSize.width;
    var height = screeenSize.height;
    return Container(
      height: 4,
      width: width * width,
      color: Colors.red,

      child: Row(
        children: [
          const CircleAvatar(
            foregroundImage: AssetImage(
              Assets.assetsBricksnmixlogo,
            ),
          ),

          Container(
            width: width * 0.2,
            color: Colors.green,
          )
        ],
      ),
    );
  }
}