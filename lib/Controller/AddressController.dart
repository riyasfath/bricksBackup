import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/services/address_services.dart';
import 'package:get/get.dart';

class Addresscontroller extends GetxController {
  var selectedAddressIndex = 0.obs;
  RxBool isLoading = false.obs;

  void selectAddress(int index) {
    selectedAddressIndex.value = index;
  }

  Future<void> addToCart(
    pName,
    pMobileNumber,
    pHouseName,
    pPlace,
    pPincode,
    pLandmark,
  ) async {
    try {
      isLoading(true);

      String? errorMessage = await AddressServices.addAddress(
        pName,
        pMobileNumber,
        pHouseName,
        pPlace,
        pPincode,
        pLandmark,
      );

      if (errorMessage == null) {
        Get.snackbar(
          'Success',
          'New Address Created',
          backgroundColor: Appcolors.forestGreen,
          colorText: Appcolors.white,
        );
        // getCartProduct();
      } else {
        Get.snackbar(
          'Error',
          errorMessage,
          backgroundColor: Appcolors.red,
          colorText: Appcolors.white,
        );
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed To Add Address,',
        backgroundColor: Appcolors.red,
        colorText: Appcolors.white,
      );
    } finally {
      isLoading(false);
    }
  }
}
