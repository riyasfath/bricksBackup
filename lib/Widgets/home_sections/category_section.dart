import 'package:bricksnmix/designs/ResponsiveInfo.dart';
import 'package:flutter/material.dart';

class CategorySection extends StatelessWidget {
  final List<String> images = [
    'masonry-removebg-preview.png',
    'ConcreateReady-removebg-preview.png',
    'ConstructionChemicals-removebg-preview.png',
    'SteelspacersScaffolding-removebg-preview.png',
    'plasterandmoter-removebg-preview.png',
    'precast-removebg-preview.png',
    'drywall-removebg-preview.png',
    'landscape-removebg-preview.png',
    'cement_Sand-removebg-preview.png',
    'whiteewood-removebg-preview.png'
  ];

  final List<String> text = [
    'Masonry',
    'Concrete\nReady',
    'Construction chemicals',
    'Steel, spacer & Scaffolding',
    'Plaster & Mortar',
    'PreCast',
    'Drywall & Gypsum',
    'Landscape',
    'Cement & Sand',
    'White wood'
  ];

  CategorySection({super.key});

  @override
  Widget build(BuildContext context) {
    final crossAxisCount = ResponsiveInfo.isMobile(context) ? 5 : 10;

    return SizedBox(
      // color: Colors.red,
      //height: 250,
      width: double.infinity,
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: crossAxisCount,
          childAspectRatio: 0.85,
        ),
        itemCount: images.length,
        itemBuilder: (context, index) {
          return SizedBox(
            height: ResponsiveInfo.isMobile(context) ? 90 : 120,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  width: ResponsiveInfo.isMobile(context) ? 50 : 70,
                  height: ResponsiveInfo.isMobile(context) ? 50 : 70,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(colors: [
                      Color.fromARGB(255, 51, 180, 141),
                      Color.fromARGB(255, 63, 237, 71)
                    ]),
                  ),
                  child: Center(
                    child: Image.asset(
                      'assets/homecategory/${images[index]}',
                      width: ResponsiveInfo.isMobile(context) ? 50 : 60,
                      height: ResponsiveInfo.isMobile(context) ? 50 : 60,
                    ),
                  ),
                ),
                const SizedBox(
                    height:
                        5), // Optional: adjust spacing between image and text
                Text(
                  text[index],
                  maxLines: 2,
                  style: TextStyle(
                    fontSize: ResponsiveInfo.isMobile(context) ? 10 : 13,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
