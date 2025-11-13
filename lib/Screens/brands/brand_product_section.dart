import 'package:bricksnmix/Screens/brands/brand_Product_list.dart';
import 'package:bricksnmix/Screens/brands/brand_row.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:flutter/material.dart';

class BrandProductSection extends StatefulWidget {
  final int index;
  const BrandProductSection({
    super.key,
    required this.index,
  });

  @override
  State<BrandProductSection> createState() => _BrandProductSectionState();
}

class _BrandProductSectionState extends State<BrandProductSection> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Appcolors.pureWhite,
        title: const Text(
          "Brand",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: BrandRow(
                  index: widget.index,
                ),
              ),
              const BrandProductListSection(
                brandId: '',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
