import 'package:bricksnmix/domain/sponsorModel.dart';
import 'package:bricksnmix/domain/sponsorProductModel.dart';
import 'package:bricksnmix/services/home_services.dart';
import 'package:get/get.dart';

class SponsorController extends GetxController {
  RxBool isLoading = false.obs;
  RxBool isSponsorProductLoading = false.obs;
  var sponsorListList = <SponsorModel>[].obs;
  var sponsorProductList = <SponsorProductModel>[].obs;

  @override
  void onInit() {
    getAllSponsors();
    super.onInit();
  }

  void getAllSponsors() async {
    try {
      isLoading(true);
      List<SponsorModel> sponsors = await HomeServices.getSponsors();

      if (sponsors.isNotEmpty) {
        sponsorListList.value = sponsors;
      }
    } catch (e) {
      print(e);
    } finally {
      isLoading(false);
    }
  }

  void getProductWithSponsor(sponsorId) async {
    try {
      isSponsorProductLoading(true);
      List<SponsorProductModel> products =
          await HomeServices.getSponsorProduct(sponsorId);

      if (products.isNotEmpty) {
        sponsorProductList.value = products;
      }
    } catch (e) {
      print(e);
    } finally {
      isSponsorProductLoading(false);
    }
  }
}
