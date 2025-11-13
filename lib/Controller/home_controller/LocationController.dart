// import 'package:geolocator/geolocator.dart';
// import 'package:get/get_state_manager/src/simple/get_controllers.dart';

// class LocationController extends GetxController {
//   @override
//   void onInit() {
//     getCurrentLocation();
//     super.onInit();
//   }

//   Future<void> getCurrentLocation() async {
//     await requestLocationPermission();
//     const LocationSettings locationSettings = LocationSettings(
//       accuracy: LocationAccuracy.high,
//       distanceFilter: 100,
//     );
//     Position position =
//         await Geolocator.getCurrentPosition(locationSettings: locationSettings);
//   }

//   Future<void> requestLocationPermission() async {
//     LocationPermission permission = await Geolocator.checkPermission();

//     if (permission == LocationPermission.denied) {
//       permission = await Geolocator.requestPermission();
//       if (permission == LocationPermission.denied) {
//         print('Location permissions are denied');
//         return;
//       }
//     }

//     if (permission == LocationPermission.deniedForever) {
//       print(
//           'Location permissions are permanently denied. Enable it from settings.');
//       return;
//     }
//     print('Location permissions granted.');
//   }

//   // define api function here.....
// }

// import 'dart:convert';
// import 'package:bricksnmix/domain/nearestsupplierModel.dart';
// import 'package:bricksnmix/utils/constants.dart';
// import 'package:geocoding/geocoding.dart';
// import 'package:geolocator/geolocator.dart';
// import 'package:get/get.dart';
// import 'package:http/http.dart' as http;

// class LocationController extends GetxController {
//   // Current location and derived country
//   Rx<Position?> currentPosition = Rx<Position?>(null);
//   RxString currentCountry = ''.obs;

//   // Country check + nearby supplier state
//   RxBool isInsideSelectedCountry = false.obs;
//   RxList<NearestModel> nearestSuppliers = <NearestModel>[].obs;

//   // Loading & error handling
//   RxBool isLoadingSuppliers = false.obs;
//   RxString supplierErrorMessage = ''.obs;

//   @override
//   void onInit() {
//     super.onInit();
//     initLocation();
//   }

//   /// Initialize by fetching user’s current location and country
//   Future<void> initLocation() async {
//     try {
//       bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
//       if (!serviceEnabled) {
//         Get.snackbar("Location Disabled",
//             "Please enable location services in your settings.");
//         return;
//       }

//       await _ensureLocationPermission();

//       // Get precise current position
//       Position position = await Geolocator.getCurrentPosition(
//         desiredAccuracy: LocationAccuracy.high,
//       );

//       currentPosition.value = position;
//       await _getCountryFromCoordinates(position);
//     } catch (e) {
//       print("Error initializing location: $e");
//       Get.snackbar("Location Error", "Unable to get your location. Try again.");
//     }
//   }

//   /// Request permission if not already granted
//   Future<void> _ensureLocationPermission() async {
//     LocationPermission permission = await Geolocator.checkPermission();

//     if (permission == LocationPermission.denied) {
//       permission = await Geolocator.requestPermission();
//       if (permission == LocationPermission.denied) {
//         throw Exception("Location permission denied");
//       }
//     }

//     if (permission == LocationPermission.deniedForever) {
//       Get.snackbar("Permission Denied",
//           "Location permissions are permanently denied. Please enable them in app settings.");
//       throw Exception("Location permission denied forever");
//     }
//   }

//   /// Convert coordinates → country name
//   Future<void> _getCountryFromCoordinates(Position position) async {
//     try {
//       List<Placemark> placemarks =
//           await placemarkFromCoordinates(position.latitude, position.longitude);
//       if (placemarks.isNotEmpty) {
//         currentCountry.value = placemarks.first.country ?? '';
//         print("Detected country: ${currentCountry.value}");
//       }
//     } catch (e) {
//       print("Error determining country: $e");
//       Get.snackbar("Error", "Unable to determine your country.");
//     }
//   }

//   /// Public function to call when user changes app country
//   Future<void> handleCountryChange(String selectedCountry) async {
//     try {
//       if (currentPosition.value == null) {
//         await initLocation();
//       }

//       if (currentCountry.value.isEmpty) {
//         await _getCountryFromCoordinates(currentPosition.value!);
//       }

//       final userCountry = currentCountry.value;
//       isInsideSelectedCountry.value = userCountry.toLowerCase().trim() ==
//           selectedCountry.toLowerCase().trim();

//       if (isInsideSelectedCountry.value) {
//         Get.snackbar("Location Verified",
//             "You’re currently in $userCountry. Showing nearby sellers.");
//         await fetchNearestSuppliers(
//           currentPosition.value!.latitude,
//           currentPosition.value!.longitude,
//         );
//       } else {
//         nearestSuppliers.clear();
//         Get.snackbar(
//           "Different Country Detected",
//           "You are currently in $userCountry, not in $selectedCountry.",
//           duration: const Duration(seconds: 3),
//         );
//       }
//     } catch (e) {
//       print("Error verifying country: $e");
//       isInsideSelectedCountry.value = false;
//       nearestSuppliers.clear();
//       Get.snackbar("Error", "Failed to verify country. Please try again.");
//     }
//   }

//   /// Fetch nearby suppliers via API
//   Future<void> fetchNearestSuppliers(
//     double latitude,
//     double longitude, {
//     int radius = 10,
//   }) async {
//     isLoadingSuppliers(true);
//     supplierErrorMessage.value = '';

//     try {
//       final url = Uri.parse(
//         ApiConstants.nearestSuppliersEndpoint(
//           latitude: latitude,
//           longitude: longitude,
//           radius: radius,
//         ),
//       );

//       print("Fetching nearest suppliers from: $url");

//       final response = await http.get(url);

//       if (response.statusCode == 200) {
//         final data = jsonDecode(response.body);
//         final suppliersJson = data['suppliers'] as List<dynamic>? ?? [];

//         if (suppliersJson.isEmpty) {
//           supplierErrorMessage.value = "No nearby suppliers found.";
//           nearestSuppliers.clear();
//         } else {
//           nearestSuppliers.value =
//               suppliersJson.map((e) => NearestModel.fromJson(e)).toList();
//           print("Loaded ${nearestSuppliers.length} nearby suppliers");
//         }
//       } else {
//         supplierErrorMessage.value =
//             "Failed to load suppliers (Code: ${response.statusCode})";
//         nearestSuppliers.clear();
//       }
//     } catch (e) {
//       supplierErrorMessage.value = "Error fetching suppliers: $e";
//       nearestSuppliers.clear();
//       print("Error fetching suppliers: $e");
//     } finally {
//       isLoadingSuppliers(false);
//     }
//   }
// }

import 'dart:convert';
import 'package:bricksnmix/domain/nearestsupplierModel.dart';
import 'package:bricksnmix/domain/offerProductModel.dart';
import 'package:bricksnmix/domain/productModel.dart';
import 'package:bricksnmix/domain/sponsorModel.dart';
import 'package:bricksnmix/domain/supplierBrandModel.dart';
import 'package:bricksnmix/services/home_services.dart';
import 'package:bricksnmix/utils/constants.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:hive/hive.dart';
import 'package:http/http.dart' as http;

class LocationSupplierController extends GetxController {
  // ========== Location State ==========
  Rx<Position?> currentPosition = Rx<Position?>(null);
  RxString currentCountry = ''.obs;
  RxBool locationPermissionGranted = false.obs;

  // ========== Country Verification ==========
  RxBool isInsideSelectedCountry = false.obs;
  RxString selectedCountry = ''.obs;

  // ========== Supplier State ==========
  var nearestSuppliers = <NearestModel>[].obs;
  var supplierBrandList = <SupplierBrandModel>[].obs;
  var supplierSponsorList = <SponsorModel>[].obs;
  var supplierProductList = <ProductModel>[].obs;
  var supplierOfferProductList = <OfferProductModel>[].obs;

  // ========== Loading States ==========
  var isInitializing = false.obs;
  var nearestSupplierLoading = false.obs;
  var supplierBrandLoading = false.obs;
  var supplierSponsorLoading = false.obs;
  var supplierProductLoading = false.obs;
  var supplierOfferProductLoading = false.obs;

  // ========== Error & UI State ==========
  var errorMessage = ''.obs;
  var isPopupShown = false.obs;

  // Hive box for saved country
  final _settingsBox = Hive.box('userBox');

  @override
  void onInit() {
    super.onInit();
    initializeLocation();
    _loadSavedCountry();
  }

  /// Load saved country from Hive
  void _loadSavedCountry() {
    selectedCountry.value = _settingsBox.get('country', defaultValue: '');
  }

  /// Initialize location on app start
  Future<void> initializeLocation() async {
    try {
      isInitializing(true);
      await _ensureLocationPermission();
      await _getCurrentPosition();
      await _getCountryFromCoordinates();

      // Check if we should show suppliers
      if (selectedCountry.value.isNotEmpty) {
        await _verifyCountryAndFetchSuppliers();
      }
    } catch (e) {
      errorMessage.value = e.toString();
      print("Location initialization error: $e");
    } finally {
      isInitializing(false);
    }
  }

  /// Request and check location permissions
  Future<void> _ensureLocationPermission() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      Get.snackbar(
        "Location Disabled",
        "Please enable location services in your settings.",
        snackPosition: SnackPosition.BOTTOM,
      );
      throw Exception("Location services are disabled");
    }

    LocationPermission permission = await Geolocator.checkPermission();

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        Get.snackbar(
          "Permission Denied",
          "Location permission is required to find nearby suppliers.",
          snackPosition: SnackPosition.BOTTOM,
        );
        throw Exception("Location permission denied");
      }
    }

    if (permission == LocationPermission.deniedForever) {
      Get.snackbar(
        "Permission Denied Forever",
        "Please enable location permission in app settings.",
        snackPosition: SnackPosition.BOTTOM,
      );
      throw Exception("Location permission denied forever");
    }

    locationPermissionGranted.value = true;
  }

  /// Get current GPS position
  Future<void> _getCurrentPosition() async {
    try {
      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );
      currentPosition.value = position;
      print("📍 Current location: ${position.latitude}, ${position.longitude}");
    } catch (e) {
      print("Error getting position: $e");
      throw Exception("Unable to get current location");
    }
  }

  /// Convert GPS coordinates to country name using reverse geocoding
  Future<void> _getCountryFromCoordinates() async {
    try {
      if (currentPosition.value == null) return;

      List<Placemark> placemarks = await placemarkFromCoordinates(
        currentPosition.value!.latitude,
        currentPosition.value!.longitude,
      );

      if (placemarks.isNotEmpty) {
        currentCountry.value = placemarks.first.country ?? '';
        print("🌍 Detected country: ${currentCountry.value}");
      }
    } catch (e) {
      print("Error determining country: $e");
      Get.snackbar("Error", "Unable to determine your country.");
    }
  }

  /// ✅ Main function: Handle country change from settings
  Future<void> handleCountryChange(String newSelectedCountry) async {
    try {
      selectedCountry.value = newSelectedCountry;

      // Ensure we have current location
      if (currentPosition.value == null) {
        await initializeLocation();
      }

      // Ensure we know user's country
      if (currentCountry.value.isEmpty && currentPosition.value != null) {
        await _getCountryFromCoordinates();
      }

      await _verifyCountryAndFetchSuppliers();
    } catch (e) {
      print("Error handling country change: $e");
      isInsideSelectedCountry.value = false;
      nearestSuppliers.clear();
      Get.snackbar("Error", "Failed to verify country. Please try again.");
    }
  }

  /// Verify if user is in selected country and fetch suppliers accordingly
  Future<void> _verifyCountryAndFetchSuppliers() async {
    final userCountry = currentCountry.value.toLowerCase().trim();
    final selected = selectedCountry.value.toLowerCase().trim();

    print("🔍 Comparing: User country='$userCountry' vs Selected='$selected'");

    isInsideSelectedCountry.value = userCountry == selected;

    if (isInsideSelectedCountry.value) {
      // ✅ User is in the selected country → fetch suppliers
      print("✅ User is in $selected. Fetching nearby suppliers...");

      Get.snackbar(
        "Location Verified",
        "You're in ${selectedCountry.value}. Showing nearby suppliers.",
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 2),
      );

      if (currentPosition.value != null) {
        await fetchNearestSuppliers();
      }
    } else {
      // ❌ User is NOT in selected country → hide suppliers
      print("❌ User is in $userCountry, not in $selected. Hiding suppliers.");

      nearestSuppliers.clear();
      isPopupShown(false);

      Get.snackbar(
        "Different Location",
        "You're in $userCountry, not in ${selectedCountry.value}. Nearby suppliers hidden.",
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 3),
      );
    }
  }

  /// Fetch nearest suppliers from API (only when country matches)
  Future<void> fetchNearestSuppliers({int radius = 15}) async {
    try {
      nearestSupplierLoading(true);
      errorMessage.value = '';

      if (currentPosition.value == null) {
        throw Exception("Location not available");
      }

      final position = currentPosition.value!;
      final latitude = position.latitude;
      final longitude = position.longitude;

      // Build API URL
      final url = Uri.parse(
        ApiConstants.nearestSuppliersEndpoint(
          latitude: latitude,
          longitude: longitude,
          radius: radius,
        ),
      );

      print("🔗 Fetching suppliers from: $url");

      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        // Check API status
        final status = data['Status']?.toString() ?? '0';

        if (status == '1') {
          // Success - parse the Data array
          final suppliersJson = data['Data'] as List<dynamic>? ?? [];

          if (suppliersJson.isEmpty) {
            errorMessage.value =
                "No suppliers found within ${radius}km radius.";
            nearestSuppliers.clear();
            isPopupShown(false);

            print("ℹ️ No suppliers found within ${radius}km");
          } else {
            nearestSuppliers.value = suppliersJson
                .map((json) => NearestModel.fromJson(json))
                .toList();
            isPopupShown(true);

            print("✅ Loaded ${nearestSuppliers.length} nearby suppliers");
            print("📨 API Message: ${data['message']}");
          }
        } else {
          // API returned status != 1
          errorMessage.value = data['message'] ?? "Failed to load suppliers";
          nearestSuppliers.clear();
          isPopupShown(false);

          Get.snackbar(
            "API Error",
            errorMessage.value,
            snackPosition: SnackPosition.BOTTOM,
          );
        }
      } else {
        errorMessage.value = "Server error (${response.statusCode})";
        nearestSuppliers.clear();
        isPopupShown(false);

        Get.snackbar(
          "Error",
          "Unable to fetch nearby suppliers. Please try again.",
          snackPosition: SnackPosition.BOTTOM,
        );
      }
    } catch (e) {
      errorMessage.value = e.toString();
      nearestSuppliers.clear();
      isPopupShown(false);
      print("❌ Error fetching suppliers: $e");

      Get.snackbar(
        "Error",
        "Something went wrong. Please check your internet connection.",
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      nearestSupplierLoading(false);
    }
  }

  /// Refresh location and suppliers
  Future<void> refreshSuppliers() async {
    await _getCurrentPosition();
    await _getCountryFromCoordinates();

    if (selectedCountry.value.isNotEmpty) {
      await _verifyCountryAndFetchSuppliers();
    }
  }

  /// Change search radius
  Future<void> changeRadius(int newRadius) async {
    if (isInsideSelectedCountry.value) {
      await fetchNearestSuppliers(radius: newRadius);
    }
  }

  // ========== Supplier Details Methods ==========

  Future<void> getAllSupplierBrands(int supplierId) async {
    try {
      supplierBrandLoading(true);
      List<SupplierBrandModel> brands =
          await HomeServices.getSupplierbrands(supplierId);

      supplierBrandList.value = brands;
    } catch (e) {
      print("Error fetching brands: $e");
      errorMessage.value = "Failed to load brands";
    } finally {
      supplierBrandLoading(false);
    }
  }

  Future<void> getAllSponsorsById(int sponsorId) async {
    try {
      supplierSponsorLoading(true);
      List<SponsorModel> sponsors =
          await HomeServices.getSponsorsById(sponsorId);

      supplierSponsorList.value = sponsors;
    } catch (e) {
      print("Error fetching sponsors: $e");
      errorMessage.value = "Failed to load sponsors";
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
        errorMessage.value = "No products found for this supplier.";
      }
    } catch (e) {
      errorMessage.value = "Failed to load products: ${e.toString()}";
      print("Error fetching products: $e");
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
        errorMessage.value = "No offer products found.";
      }
    } catch (e) {
      errorMessage.value = "Failed to load offers: ${e.toString()}";
      print("Error fetching offer products: $e");
    } finally {
      supplierOfferProductLoading(false);
    }
  }

  // ========== Helper Getters ==========

  String get getErrorMessage => errorMessage.value;
  bool get isLoadingState => nearestSupplierLoading.value;
  bool get hasLocation => currentPosition.value != null;
  bool get shouldShowSuppliers =>
      isInsideSelectedCountry.value && nearestSuppliers.isNotEmpty;

  String get currentLocationString {
    if (currentPosition.value == null) return "Unknown";
    return "${currentPosition.value!.latitude.toStringAsFixed(4)}, "
        "${currentPosition.value!.longitude.toStringAsFixed(4)}";
  }

  void setPopupShown(bool value) {
    isPopupShown.value = value;
  }
}
