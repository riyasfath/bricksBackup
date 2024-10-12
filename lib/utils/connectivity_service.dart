// import 'package:connectivity_plus/connectivity_plus.dart';
// import 'package:get/get.dart';

// class ConnectivityService extends GetxController {
//   var isConnected = false.obs;

//   @override
//   void onInit() {
//     super.onInit();
//     // Listen for connectivity changes
//     Connectivity().onConnectivityChanged.listen(_updateConnectionStatus);
//     // Check initial connectivity status
//     _checkInitialConnectivity();
//   }

//   void _checkInitialConnectivity() async {
//     try {
//       var result = await Connectivity().checkConnectivity();
//       _updateConnectionStatus(result);
//     } catch (e) {
//       print("Error checking connectivity: $e");
//       // Handle the error (e.g., set isConnected to false)
//       isConnected.value = false;
//     }
//   }

//   // Update connection status based on connectivity changes
//   void _updateConnectionStatus(ConnectivityResult result) {
//     print("Connectivity changed: $result"); // Debug print

//     // Update the observable based on connectivity
//     if (result == ConnectivityResult.mobile ||
//         result == ConnectivityResult.wifi) {
//       isConnected.value = true; // Set to connected
//     } else {
//       isConnected.value = false; // Set to disconnected
//     }
//   }
// }
