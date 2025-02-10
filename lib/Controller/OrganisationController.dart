import 'package:bricksnmix/domain/organisationModel.dart';
import 'package:bricksnmix/services/organisation_services.dart';
import 'package:get/get.dart';

class OrganizationController extends GetxController {
  var organizationList = <OrganizationModel>[].obs;
  var isLoading = false.obs;
  var errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchOrganization();
  }

  Future<void> fetchOrganization() async {
    isLoading.value = true;
    errorMessage.value = '';
    try {
      final organizations = await OrganizationService.getOrganization();
      organizationList.assignAll(organizations);
    } catch (e) {
      errorMessage.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> updateOrganization(
    String name,
    String licenseNumber,
    String bankName,
    String accountNumber,
    String ifsc,
    String taxNumber,
    String address,
    String location,
  ) async {
    isLoading.value = true;
    errorMessage.value = '';
    try {
      final error = await OrganizationService.editOrganization(
        name,
        licenseNumber,
        bankName,
        accountNumber,
        ifsc,
        taxNumber,
        address,
        location,
      );
      if (error == null) {
        fetchOrganization();
      } else {
        errorMessage.value = error;
      }
    } catch (e) {
      errorMessage.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }
}
