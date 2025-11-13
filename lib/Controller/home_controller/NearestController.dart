import 'package:bricksnmix/domain/nearestsupplierModel.dart';
import 'package:bricksnmix/domain/offerProductModel.dart';
import 'package:bricksnmix/domain/productModel.dart';
import 'package:bricksnmix/domain/sponsorModel.dart';
import 'package:bricksnmix/domain/supplierBrandModel.dart';
import 'package:bricksnmix/services/home_services.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';

class NearestSuppliersController extends GetxController {
  var nearestSuppliers = <NearestModel>[].obs;
  var supplierBrandList = <SupplierBrandModel>[].obs;
  var supplierSponsorList = <SponsorModel>[].obs;
  var supplierProductList = <ProductModel>[].obs;
  var supplierOfferProductList = <OfferProductModel>[].obs;
  var nearestSupplierLoading = true.obs;
  var supplierBrandLoading = true.obs;
  var supplierSponsorLoading = true.obs;
  var supplierProductLoading = true.obs;
  var supplierOfferProductLoading = true.obs;
  var errorMessage = ''.obs;
  var isPopupShown = false.obs;

  void setPopupShown(bool value) {
    isPopupShown.value = value;
  }

  Future<void> fetchNearestSuppliers() async {
    try {
      nearestSupplierLoading.value = true;
      Position position = await getCurrentLocation();
      final latitude = position.latitude;
      final longitude = position.longitude;
      // const latitude = 11.8745;
      // const longitude = 75.3704;
      const radius = 10;
      var suppliers = await HomeServices.getNearestSuppliers(
        latitude: latitude,
        longitude: longitude,
        radius: radius,
      );

      nearestSuppliers.value = suppliers;
      if (nearestSuppliers.isEmpty) {
        isPopupShown(false);
      } else {
        isPopupShown(true);
      }
    } catch (e) {
      errorMessage.value = e.toString();
    } finally {
      nearestSupplierLoading.value = false;
    }
  }

  Future<Position> getCurrentLocation() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      throw Exception("Location services are disabled");
    }

    LocationPermission permission = await Geolocator.requestPermission();
    if (permission == LocationPermission.denied) {
      throw Exception("Location permission denied");
    }

    return await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high);
  }

  Future<void> getAllSupplierBrands(supplierId) async {
    try {
      supplierBrandLoading(true);
      List<SupplierBrandModel> brands =
          await HomeServices.getSupplierbrands(supplierId);

      if (brands.isNotEmpty) {
        supplierBrandList.value = brands;
      }
    } catch (e) {
      print(e);
    } finally {
      supplierBrandLoading(false);
    }
  }

  void getAllSponsorsById(int sponsorId) async {
    try {
      supplierSponsorLoading(true);
      List<SponsorModel> sponsors =
          await HomeServices.getSponsorsById(sponsorId);

      if (sponsors.isNotEmpty) {
        supplierSponsorList.value = sponsors;
      }
    } catch (e) {
      print(e);
    } finally {
      supplierSponsorLoading(false);
    }
  }

  Future<void> getAllProductsById(int supplierId) async {
    try {
      supplierProductLoading(true);
      List<ProductModel> products =
          await HomeServices.getAllSupplierProduct(supplierId);

      if (products.isNotEmpty) {
        supplierProductList.value = products;
      } else {
        errorMessage("No products found for this supplier.");
      }
    } catch (e) {
      errorMessage(e.toString());
    } finally {
      supplierProductLoading(false);
    }
  }

  Future<void> getOfferProductsById(int supplierId) async {
    try {
      supplierOfferProductLoading(true);
      List<OfferProductModel> products =
          await HomeServices.getOfferProductBySupplierId(supplierId);

      if (products.isNotEmpty) {
        supplierOfferProductList.value = products;
      } else {
        errorMessage("No products found for this supplier.");
      }
    } catch (e) {
      errorMessage(e.toString());
    } finally {
      supplierOfferProductLoading(false);
    }
  }

  // Method to get error message
  String get getErrorMessage => errorMessage.value;

  // Method to get loading state
  bool get isLoadingState => nearestSupplierLoading.value;
}

// Dyanmic

// import 'package:bricksnmix/domain/nearestsupplierModel.dart';
// import 'package:bricksnmix/services/home_services.dart';
// import 'package:geolocator/geolocator.dart';
// import 'package:get/get.dart';

// class NearestSuppliersController extends GetxController {
//   var isLoadingState = true.obs;
//   var nearestSuppliers = <NearestModel>[].obs;
//   var getErrorMessage = ''.obs;

//   Future<void> fetchNearestSuppliers() async {
//     try {
//       Position position = await _getCurrentLocation();
//       final latitude = position.latitude;
//       final longitude = position.longitude;
//       final radius = 10;

//       isLoadingState(true);
//       final suppliers = await HomeServices.getNearestSuppliers(
//         latitude: latitude,
//         longitude: longitude,
//         radius: radius,
//       );

//       nearestSuppliers.assignAll(suppliers);
//     } catch (e) {
//       getErrorMessage.value = e.toString();
//     } finally {
//       isLoadingState(false);
//     }
//   }

//   Future<Position> _getCurrentLocation() async {
//     bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
//     if (!serviceEnabled) {
//       throw Exception("Location services are disabled");
//     }

//     LocationPermission permission = await Geolocator.requestPermission();
//     if (permission == LocationPermission.denied) {
//       throw Exception("Location permission denied");
//     }

//     return await Geolocator.getCurrentPosition(
//         desiredAccuracy: LocationAccuracy.high);
//   }
// }
