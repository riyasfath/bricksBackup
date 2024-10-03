import 'package:bricksnmix/Controller/AddressController.dart';
import 'package:bricksnmix/Screens/address/select_address.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:bricksnmix/services/address_services.dart';
import 'package:bricksnmix/domain/addressModel.dart';
import 'package:bricksnmix/Custom_Widget/snackbar/failure_snackbar.dart';
import 'package:bricksnmix/Custom_Widget/snackbar/success_snackbar.dart';

class EditAddressController extends GetxController {
  RxBool isLoading = false.obs;
  RxBool getAddressLoading = false.obs;
  var addressList = <AddressModel>[].obs;
  Rx<AddressModel?> addressToEdit = Rx<AddressModel?>(null);
  final Addresscontroller addresscontroller = Get.put(Addresscontroller());

  Future<void> getAddressById(int addressId) async {
    try {
      getAddressLoading(true);
      List<AddressModel> addressItems =
          await AddressServices.getAddressById(addressId);
      if (addressItems != null && addressItems.isNotEmpty) {
        addressList.value = addressItems;
      } else {
        addressList.clear();
      }
    } catch (e) {
      print(e);
    } finally {
      getAddressLoading(false);
      update();
    }
  }

  Future<void> updateAddress({
    required int addressId,
    required String name,
    required String mobileNumber,
    required String houseName,
    required int pincode,
    required String city,
    required String landmark,
    required String state,
  }) async {
    try {
      isLoading(true);

      String? errorMessage = await AddressServices.updateAddress(
        addressId,
        name,
        mobileNumber,
        houseName,
        city,
        pincode,
        landmark,
        state,
      );

      if (errorMessage == null) {
        addresscontroller.onInit();
        showCustomSnackbar('Address Updated Successfully');
        Get.off(() => const SelectAddress());
        // Get.to(() => const SelectAddress());
      } else {
        showFailureSnackbar('Error', errorMessage);
      }
    } catch (e) {
      showFailureSnackbar('Error', 'Failed to update address');
    } finally {
      isLoading(false);
    }
  }
}
