// import 'package:bricksnmix/utils/internet_checker/no_internet_page.dart';
// import 'package:connectivity_plus/connectivity_plus.dart';
// import 'dart:async';
// import 'package:flutter/material.dart';

// class InternetCheckerApp extends StatefulWidget {
//   final Widget child;

//   const InternetCheckerApp({super.key, required this.child});

//   @override
//   _InternetCheckerAppState createState() => _InternetCheckerAppState();
// }

// class _InternetCheckerAppState extends State<InternetCheckerApp> {
//   late StreamSubscription<ConnectivityResult> _subscription;
//   bool hasConnection = true;

//   @override
//   void initState() {
//     super.initState();

//     // Check initial connectivity status
//     checkConnectivity();

//     // Listen for connectivity changes
//     _subscription = Connectivity()
//         .onConnectivityChanged
//         .listen((ConnectivityResult result) {
//       bool isConnected = result != ConnectivityResult.none;
//       print('Connection changed: $result'); // Print when connection changes
//       setState(() {
//         hasConnection = isConnected;
//       });
//     });
//   }

//   @override
//   void dispose() {
//     _subscription.cancel();
//     super.dispose();
//   }

//   // Function to check initial connectivity and print the result
//   void checkConnectivity() async {
//     var result = await Connectivity().checkConnectivity();
//     print('Initial connection status: $result');
//     setState(() {
//       hasConnection = result != ConnectivityResult.none;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     // Show NoInternetPage if there's no connection
//     if (!hasConnection) {
//       return const NoInternetPage();
//     }

//     // Otherwise, show the main app
//     return widget.child;
//   }
// }
import 'package:bricksnmix/utils/internet_checker/no_internet_page.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'dart:async';
import 'package:flutter/material.dart';

class InternetCheckerApp extends StatefulWidget {
  final Widget child;

  const InternetCheckerApp({super.key, required this.child});

  @override
  State<InternetCheckerApp> createState() => _InternetCheckerAppState();
}

class _InternetCheckerAppState extends State<InternetCheckerApp> {
  late StreamSubscription<List<ConnectivityResult>> _subscription;
  bool hasConnection = true;

  @override
  void initState() {
    super.initState();
    _checkConnectivity();

    _subscription = Connectivity()
        .onConnectivityChanged
        .listen((List<ConnectivityResult> result) {
      final isConnected = result.any((r) => r != ConnectivityResult.none);

      setState(() {
        hasConnection = isConnected;
      });
    });
  }

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }

  Future<void> _checkConnectivity() async {
    final result = await Connectivity().checkConnectivity();
    setState(() {
      hasConnection = result.any((r) => r != ConnectivityResult.none);
    });
  }

  @override
  Widget build(BuildContext context) {
    if (!hasConnection) {
      return const NoInternetPage();
    }
    return widget.child;
  }
}
