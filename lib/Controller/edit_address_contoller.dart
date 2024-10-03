import 'package:get/get.dart';
import 'package:bricksnmix/services/address_services.dart';
import 'package:bricksnmix/domain/addressModel.dart';
import 'package:bricksnmix/Custom_Widget/snackbar/failure_snackbar.dart';
import 'package:bricksnmix/Custom_Widget/snackbar/success_snackbar.dart';

class EditAddressController extends GetxController {
  RxBool isLoading = false.obs;
  Rx<AddressModel?> addressToEdit = Rx<AddressModel?>(null);

  /// Fetches the address by its ID and updates the state
  Future<void> getAddressById(int addressId) async {
    try {
      isLoading(true);
      AddressModel? address = await AddressServices.getAddressById(addressId);

      if (address != null) {
        addressToEdit.value = address; // Store the retrieved address
      } else {
        showFailureSnackbar('Error', 'Address not found');
      }
    } catch (e) {
      showFailureSnackbar('Error', 'Failed to fetch address');
    } finally {
      isLoading(false);
    }
  }

  /// Updates the address using the provided details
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
        showCustomSnackbar('Address Updated Successfully');
        // Optionally navigate back or refresh the address list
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
