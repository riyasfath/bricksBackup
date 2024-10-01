import 'package:bricksnmix/Screens/address/select_address.dart';
import 'package:bricksnmix/domain/addressModel.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/services/address_services.dart';
import 'package:bricksnmix/services/auth_storage.dart';
import 'package:get/get.dart';

class Addresscontroller extends GetxController {
  var selectedAddressIndex = 0.obs;
  RxBool isLoading = false.obs;
  RxBool getAddressLoading = false.obs;
  var addressList = <AddressModel>[].obs;

  void selectAddress(int index) {
    selectedAddressIndex.value = index;
  }

  @override
  void onInit() {
    getAddresses();
    super.onInit();
  }

  Future<void> addAddress(
    pName,
    pMobileNumber,
    pHouseName,
    pPincode,
    pPlace,
    pLandmark,
    pState,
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
        pState,
      );

      if (errorMessage == null) {
        Get.snackbar(
          'Success',
          'New Address Created',
          backgroundColor: Appcolors.forestGreen,
          colorText: Appcolors.white,
        );
        Get.to(() => const SelectAddress());
        getAddresses();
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

  Future<void> getAddresses() async {
    try {
      getAddressLoading(true);
      List<AddressModel> addressItems = await AddressServices.getAddress();
      if (addressItems != null && addressItems.isNotEmpty) {
        addressList.value = addressItems;
      } else {
        addressList.clear();
      }
    } catch (e) {
      print(e);
    } finally {
      getAddressLoading(false);
    }
  }

  Future<void> deleteAddress(addresssId) async {
    final token = await getToken();

    if (token == null) {
      print('No token found');
      return;
    }

    try {
      var result = await AddressServices.deleteFromAddress(addresssId);

      if (result == null) {
        Get.snackbar(
          'Success',
          'Product Deleted Successfully',
          backgroundColor: Appcolors.forestGreen,
          colorText: Appcolors.white,
        );
        update();
        getAddresses();
      } else {
        Get.snackbar(
          'Error',
          'Failed to Delete',
          backgroundColor: Appcolors.red,
          colorText: Appcolors.white,
        );
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'failed to Delete',
        backgroundColor: Appcolors.red,
        colorText: Appcolors.white,
      );
    }
  }
}
