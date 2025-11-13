import 'package:bricksnmix/Controller/OrderSummaryController.dart';
import 'package:bricksnmix/Custom_Widget/snackbar/failure_snackbar.dart';
import 'package:bricksnmix/Custom_Widget/snackbar/success_snackbar.dart';
import 'package:bricksnmix/Screens/OrderFlow/order_summary.dart';
import 'package:bricksnmix/Screens/address/select_address.dart';
import 'package:bricksnmix/domain/addressModel.dart';
import 'package:bricksnmix/services/address_services.dart';
import 'package:bricksnmix/services/auth_storage.dart';
import 'package:get/get.dart';

class Addresscontroller extends GetxController {
  var selectedAddressIndex = 0.obs;
  RxBool isLoading = false.obs;
  RxBool getAddressLoading = false.obs;
  RxBool selectDefaultAddressLoading = false.obs;
  var addressList = <AddressModel>[].obs;
  final OrderSummaryController orderSummaryController =
      Get.put(OrderSummaryController());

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
    pCountry,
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
        pCountry,
      );

      if (errorMessage == null) {
        showCustomSnackbar('New Address Created');

        Get.to(() => const SelectAddress());
        getAddresses();
      } else {
        showFailureSnackbar('Error', errorMessage);
      }
    } catch (e) {
      showFailureSnackbar('Error', 'Failed To Add Address');
    } finally {
      isLoading(false);
    }
  }

  Future<void> getAddresses() async {
    try {
      getAddressLoading(true);
      List<AddressModel> addressItems = await AddressServices.getAddress();
      if (addressItems.isNotEmpty) {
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
        // showSuccessSnackbar('Success', 'Addresss Deleted Successfully');
        showCustomSnackbar('Addresss Deleted Successfully');

        update();
        getAddresses();
      } else {
        showFailureSnackbar('Error', 'Failed to Delete');
      }
    } catch (e) {
      showFailureSnackbar('Error', 'Failed to Delete');
    }
  }

  Future<void> selectDeliveryAddress(addresssId) async {
    try {
      isLoading(true);

      String? errorMessage = await AddressServices.selectDeliveryAddress(
        addresssId,
      );

      if (errorMessage == null) {
        showCustomSnackbar('Delivery Address Seleted');

        Get.to(() => const SelectAddress());
        getAddresses();
      } else {
        showFailureSnackbar('Error', errorMessage);
      }
    } catch (e) {
      showFailureSnackbar('Error', 'Failed To Select Address');
    } finally {
      isLoading(false);
    }
  }

  Future<void> selectDefaultAddress(pAddressId) async {
    try {
      selectDefaultAddressLoading(true);

      String? errorMessage =
          await AddressServices.selectDefaultAddress(pAddressId);

      if (errorMessage == null) {
        showCustomSnackbar('Address Selected');

        orderSummaryController.getAddresses();
        Get.off(() => const OrderSummary());
        // getAddresses();
      } else {
        showFailureSnackbar('Error', errorMessage);
      }
    } catch (e) {
      showFailureSnackbar('Error', 'Failed To Select Address');
    } finally {
      selectDefaultAddressLoading(false);
    }
  }
}
