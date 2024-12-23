import 'package:bricksnmix/Screens/brands/brand_Product_list.dart';
import 'package:bricksnmix/Screens/brands/brand_row.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:flutter/material.dart';

class BrandProductSection extends StatefulWidget {
  const BrandProductSection({
    super.key,
  });

  @override
  State<BrandProductSection> createState() => _BrandProductSectionState();
}

class _BrandProductSectionState extends State<BrandProductSection> {
  @override
  Widget build(BuildContext context) {
    var screenSize = MediaQuery.of(context).size;
    var width = screenSize.width;
    var height = screenSize.height;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Appcolors.pureWhite,
        title: const Text(
          "Brand",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: const Padding(
        padding: EdgeInsets.all(10),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.all(8.0),
                child: BrandRow(),
              ),
              BrandProductListSection(
                brandId: '',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
