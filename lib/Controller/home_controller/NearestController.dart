import 'package:bricksnmix/domain/nearestsupplierModel.dart';
import 'package:bricksnmix/services/home_services.dart';
import 'package:get/get.dart';

class NearestSuppliersController extends GetxController {
  var nearestSuppliers = <NearestModel>[].obs;
  var isLoading = true.obs;
  var errorMessage = ''.obs;

  Future<void> fetchNearestSuppliers({
    required double latitude,
    required double longitude,
    required int radius,
  }) async {
    try {
      isLoading.value = true;
      var suppliers = await HomeServices.getNearestSuppliers(
        latitude: latitude,
        longitude: longitude,
        radius: radius,
      );

      nearestSuppliers.value = suppliers;
    } catch (e) {
      errorMessage.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }

  // Method to get error message
  String get getErrorMessage => errorMessage.value;

  // Method to get loading state
  bool get isLoadingState => isLoading.value;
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
