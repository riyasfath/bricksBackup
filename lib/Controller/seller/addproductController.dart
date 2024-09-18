import 'package:bricksnmix/Screens/Seller/product_page.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/services/seller_product_services.dart';
import 'package:get/get.dart';

class AddProductController extends GetxController {
  RxBool isLoading = false.obs;
  RxBool addResult = false.obs;

  void addProduct(
    name,
    description,
    price,
    // categoryId,
    // subcategoryId,
    noOfUnits,
    minimumQuantity,
    deliveryCharge,
    // images,
  ) async {
    try {
      print("name ==> $name");
      print("description ==> $description");
      print("price ==> $price");
      print("noOfUnits ==> $noOfUnits");
      print("minimumQuantity ==> $minimumQuantity");
      print("deliveryCharge ==> $deliveryCharge");
      isLoading(true);
      // String? errorMessage = await SellerProductServices.addProduct(
      //   name,
      //   description,
      //   price,
      //   categoryId,
      //   subcategoryId,
      //   noOfUnits,
      //   minimumQuantity,
      //   deliveryCharge,
      //   images,
      // );

      // if (errorMessage == null) {
      //   addResult(true);
      //   Get.snackbar(
      //     'Success',
      //     'Product added successfully',
      //     backgroundColor: Appcolors.darkGreen, // Success color
      //     colorText: Appcolors.white,
      //   );
      //   Get.offAll(() => const ProductPage());
      // } else {
      //   addResult(false);
      //   Get.snackbar(
      //     'Error',
      //     errorMessage,
      //     backgroundColor: Appcolors.red,
      //     colorText: Appcolors.white,
      //   );
      // }
    } catch (e) {
      addResult(false);
      Get.snackbar(
        'Error',
        'Failed to add product',
        backgroundColor: Appcolors.red,
        colorText: Appcolors.white,
      );
    } finally {
      isLoading(false);
    }
  }
}
