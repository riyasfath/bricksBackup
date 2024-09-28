// import 'dart:io';

// import 'package:bricksnmix/Controller/ProductDetailsController.dart';
// import 'package:bricksnmix/Controller/home_controller/FastMovingItemsController.dart';
// import 'package:bricksnmix/Screens/product_details_page.dart';
// import 'package:bricksnmix/designs/ResponsiveInfo.dart';
// import 'package:bricksnmix/generated/assets.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_dotenv/flutter_dotenv.dart';
// import 'package:get/get.dart';

// class FastingMovingItemsSection extends StatelessWidget {
//   const FastingMovingItemsSection({super.key});

//   @override
//   Widget build(BuildContext context) {
//     String SERVER_URL = dotenv.env['SERVER_URL']!;
//     final FastmovingItemsController fastmovingItemsController =
//         Get.put(FastmovingItemsController());

//     ProductDetailsController productDetailsController =
//         Get.put(ProductDetailsController());

//     return SizedBox(
//       width: double.infinity,
//       height: MediaQuery.of(context).size.height / 1.52,
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.start,
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Padding(
//             padding: EdgeInsets.all(ResponsiveInfo.isMobile(context) ? 8 : 12),
//             child: Text(
//               "Fast Moving Items",
//               maxLines: 1,
//               style: TextStyle(
//                 fontSize: ResponsiveInfo.isMobile(context) ? 17 : 20,
//                 fontWeight: FontWeight.bold,
//                 color: Colors.black,
//               ),
//               textAlign: TextAlign.center,
//             ),
//           ),
//           Obx(
//             () => fastmovingItemsController.isLoading.isTrue
//                 ? const Expanded(
//                     child: Center(
//                     child: CircularProgressIndicator(),
//                   ))
//                 : SingleChildScrollView(
//                     child: Expanded(
//                       child: GridView.builder(
//                         shrinkWrap: true,
//                         physics: NeverScrollableScrollPhysics(),
//                         gridDelegate:
//                             const SliverGridDelegateWithFixedCrossAxisCount(
//                           crossAxisCount: 2,
//                           mainAxisSpacing: 4.0,
//                           crossAxisSpacing: 4.0,
//                         ),
//                         itemCount: fastmovingItemsController.productList.length,
//                         itemBuilder: (context, index) {
//                           return GestureDetector(
//                             child: Center(
//                               child: Padding(
//                                 padding: EdgeInsets.all(
//                                     ResponsiveInfo.isMobile(context) ? 5 : 10),
//                                 child: Container(
//                                   width: ResponsiveInfo.isMobile(context)
//                                       ? 150
//                                       : 180,
//                                   height: ResponsiveInfo.isMobile(context)
//                                       ? 185
//                                       : 215,
//                                   padding: const EdgeInsets.only(
//                                     left: 10,
//                                     right: 10,
//                                     top: 5,
//                                     bottom: 5,
//                                   ),
//                                   decoration: BoxDecoration(
//                                     border: Border.all(
//                                       color: Colors.black26,
//                                     ),
//                                     borderRadius: const BorderRadius.all(
//                                         Radius.circular(10)),
//                                     color: Colors.white,
//                                   ),
//                                   child: Column(
//                                     mainAxisAlignment: MainAxisAlignment.center,
//                                     crossAxisAlignment:
//                                         CrossAxisAlignment.center,
//                                     children: [
//                                       Expanded(
//                                         flex: 2,
//                                         child: Stack(
//                                           children: [
//                                             Center(
//                                               child: SizedBox(
//                                                 height: 90,
//                                                 width: 90,
//                                                 child: fastmovingItemsController
//                                                                 .productList[
//                                                                     index]
//                                                                 .image !=
//                                                             null &&
//                                                         Uri.tryParse(fastmovingItemsController
//                                                                     .productList[
//                                                                         index]
//                                                                     .image!)
//                                                                 ?.isAbsolute ==
//                                                             false
//                                                     ? Image.network(
//                                                         '$SERVER_URL${fastmovingItemsController.productList[index].image}',
//                                                         fit: BoxFit.cover,
//                                                         errorBuilder: (context,
//                                                                 error,
//                                                                 stackTrace) =>
//                                                             Image.asset(Assets
//                                                                 .noImageAvailable),
//                                                       )
//                                                     : Image.asset(
//                                                         Assets.noImageAvailable,
//                                                       ),
//                                               ),
//                                             ),
//                                             Align(
//                                               alignment:
//                                                   FractionalOffset.topRight,
//                                               child: Padding(
//                                                 padding: EdgeInsets.all(
//                                                   ResponsiveInfo.isMobile(
//                                                           context)
//                                                       ? 5
//                                                       : 8,
//                                                 ),
//                                                 child: Container(
//                                                   width:
//                                                       ResponsiveInfo.isMobile(
//                                                               context)
//                                                           ? 40
//                                                           : 50,
//                                                   height: 22,
//                                                   padding: EdgeInsets.all(
//                                                     ResponsiveInfo.isMobile(
//                                                             context)
//                                                         ? 3
//                                                         : 5,
//                                                   ),
//                                                   decoration: BoxDecoration(
//                                                     color: Colors.red,
//                                                     border: Border.all(
//                                                       color: Colors.red,
//                                                     ),
//                                                     borderRadius:
//                                                         const BorderRadius.all(
//                                                       Radius.circular(5),
//                                                     ),
//                                                   ),
//                                                   child: Center(
//                                                     child: Text(
//                                                       fastmovingItemsController
//                                                                   .productList[
//                                                                       index]
//                                                                   .offerPercent !=
//                                                               null
//                                                           ? fastmovingItemsController
//                                                               .productList[
//                                                                   index]
//                                                               .offerPercent
//                                                               .toString()
//                                                           : '0',
//                                                       textAlign:
//                                                           TextAlign.center,
//                                                       style: const TextStyle(
//                                                         fontSize: 10,
//                                                         color: Colors.white,
//                                                       ),
//                                                     ),
//                                                   ),
//                                                 ),
//                                               ),
//                                             )
//                                           ],
//                                         ),
//                                       ),
//                                       Expanded(
//                                         child: Padding(
//                                           padding: EdgeInsets.fromLTRB(
//                                             ResponsiveInfo.isMobile(context)
//                                                 ? 5
//                                                 : 8,
//                                             0,
//                                             0,
//                                             0,
//                                           ),
//                                           child: Column(
//                                             mainAxisAlignment:
//                                                 MainAxisAlignment.start,
//                                             crossAxisAlignment:
//                                                 CrossAxisAlignment.start,
//                                             children: [
//                                               Text(
//                                                 fastmovingItemsController
//                                                     .productList[index].name,
//                                                 maxLines: 2,
//                                                 style: TextStyle(
//                                                   fontSize:
//                                                       ResponsiveInfo.isMobile(
//                                                               context)
//                                                           ? 13
//                                                           : 15,
//                                                   fontWeight: FontWeight.bold,
//                                                 ),
//                                                 textAlign: TextAlign.center,
//                                               ),
//                                               Row(
//                                                 mainAxisAlignment:
//                                                     MainAxisAlignment
//                                                         .spaceBetween,
//                                                 children: [
//                                                   Text(
//                                                     fastmovingItemsController
//                                                                 .productList[
//                                                                     index]
//                                                                 .price !=
//                                                             null
//                                                         ? "\$ ${fastmovingItemsController.productList[index].price}"
//                                                         : "0",
//                                                     maxLines: 2,
//                                                     style: TextStyle(
//                                                       fontSize: ResponsiveInfo
//                                                               .isMobile(context)
//                                                           ? 13
//                                                           : 15,
//                                                       fontWeight:
//                                                           FontWeight.bold,
//                                                     ),
//                                                     textAlign: TextAlign.center,
//                                                   ),
//                                                   Icon(
//                                                     Icons.add_box_rounded,
//                                                     color: Colors.green,
//                                                     size:
//                                                         ResponsiveInfo.isMobile(
//                                                                 context)
//                                                             ? 18
//                                                             : 23,
//                                                   ),
//                                                 ],
//                                               )
//                                             ],
//                                           ),
//                                         ),
//                                       )
//                                     ],
//                                   ),
//                                 ),
//                               ),
//                             ),
//                             onTap: () {
//                               productDetailsController.getSingleProduct(
//                                   fastmovingItemsController
//                                       .productList[index].id);
//                               Navigator.push(
//                                 context,
//                                 MaterialPageRoute(
//                                   builder: (context) =>
//                                       const ProductDetailsPage(),
//                                 ),
//                               );
//                             },
//                           );
//                         },
//                       ),
//                     ),
//                   ),
//           ),
//         ],
//       ),
//     );
//   }
// }
import 'dart:io';
import 'package:bricksnmix/Controller/ProductDetailsController.dart';
import 'package:bricksnmix/Controller/home_controller/FastMovingItemsController.dart';
import 'package:bricksnmix/Screens/product_details_page.dart';
import 'package:bricksnmix/designs/ResponsiveInfo.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get/get.dart';

class FastingMovingItemsSection extends StatelessWidget {
  const FastingMovingItemsSection({super.key});

  @override
  Widget build(BuildContext context) {
    String SERVER_URL = dotenv.env['SERVER_URL']!;
    final FastmovingItemsController fastmovingItemsController =
        Get.put(FastmovingItemsController());

    ProductDetailsController productDetailsController =
        Get.put(ProductDetailsController());

    // Static data for 10 items
    final List<Map<String, dynamic>> staticProducts =
        List.generate(10, (index) {
      return {
        'name': 'Product ${index + 1}',
        'image': Assets.noImageAvailable, // Default image
        'offerPercent': (index + 1) * 5,
        'price': (index + 1) * 10,
        'id': index + 1,
      };
    });

    return SizedBox(
      width: double.infinity,
      height: MediaQuery.of(context).size.height / 1.52,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.all(ResponsiveInfo.isMobile(context) ? 8 : 12),
            child: Text(
              "Fast Moving Items",
              maxLines: 1,
              style: TextStyle(
                fontSize: ResponsiveInfo.isMobile(context) ? 17 : 20,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          Expanded(
            child: GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 4.0,
                crossAxisSpacing: 4.0,
              ),
              itemCount: 10,
              itemBuilder: (context, index) {
                var product = staticProducts[index];
                return GestureDetector(
                  child: Center(
                    child: Padding(
                      padding: EdgeInsets.all(
                          ResponsiveInfo.isMobile(context) ? 5 : 10),
                      child: Container(
                        width: ResponsiveInfo.isMobile(context) ? 150 : 180,
                        height: ResponsiveInfo.isMobile(context) ? 185 : 215,
                        padding: const EdgeInsets.only(
                          left: 10,
                          right: 10,
                          top: 5,
                          bottom: 5,
                        ),
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: Colors.black26,
                          ),
                          borderRadius:
                              const BorderRadius.all(Radius.circular(10)),
                          color: Colors.white,
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Expanded(
                              flex: 2,
                              child: Stack(
                                children: [
                                  Center(
                                    child: SizedBox(
                                      height: 90,
                                      width: 90,
                                      child: Image.asset(
                                        product['image'],
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                  Align(
                                    alignment: FractionalOffset.topRight,
                                    child: Padding(
                                      padding: EdgeInsets.all(
                                        ResponsiveInfo.isMobile(context)
                                            ? 5
                                            : 8,
                                      ),
                                      child: Container(
                                        width: ResponsiveInfo.isMobile(context)
                                            ? 40
                                            : 50,
                                        height: 22,
                                        padding: EdgeInsets.all(
                                          ResponsiveInfo.isMobile(context)
                                              ? 3
                                              : 5,
                                        ),
                                        decoration: BoxDecoration(
                                          color: Colors.red,
                                          border: Border.all(
                                            color: Colors.red,
                                          ),
                                          borderRadius: const BorderRadius.all(
                                            Radius.circular(5),
                                          ),
                                        ),
                                        child: Center(
                                          child: Text(
                                            product['offerPercent'].toString(),
                                            textAlign: TextAlign.center,
                                            style: const TextStyle(
                                              fontSize: 10,
                                              color: Colors.white,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  )
                                ],
                              ),
                            ),
                            Expanded(
                              child: Padding(
                                padding: EdgeInsets.fromLTRB(
                                  ResponsiveInfo.isMobile(context) ? 5 : 8,
                                  0,
                                  0,
                                  0,
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      product['name'],
                                      maxLines: 1,
                                      style: TextStyle(
                                        fontSize:
                                            ResponsiveInfo.isMobile(context)
                                                ? 13
                                                : 15,
                                        fontWeight: FontWeight.bold,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          "\$ ${product['price']}",
                                          maxLines: 2,
                                          style: TextStyle(
                                            fontSize:
                                                ResponsiveInfo.isMobile(context)
                                                    ? 13
                                                    : 15,
                                            fontWeight: FontWeight.bold,
                                          ),
                                          textAlign: TextAlign.center,
                                        ),
                                        Icon(
                                          Icons.add_box_rounded,
                                          color: Colors.green,
                                          size: ResponsiveInfo.isMobile(context)
                                              ? 18
                                              : 23,
                                        ),
                                      ],
                                    )
                                  ],
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                  ),
                  // onTap: () {
                  //   productDetailsController.getSingleProduct(product['id']);
                  //   Navigator.push(
                  //     context,
                  //     MaterialPageRoute(
                  //       builder: (context) => const ProductDetailsPage(),
                  //     ),
                  //   );
                  // },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
