// import 'package:connectivity_plus/connectivity_plus.dart';
// import 'dart:async';

// class ConnectivityService {
//   final Connectivity _connectivity = Connectivity();
//   late StreamController<ConnectivityResult> _connectionStatusController;

//   ConnectivityService() {
//     _connectionStatusController = StreamController<ConnectivityResult>();
//     _checkInitialConnection();
//     _connectivity.onConnectivityChanged.listen((ConnectivityResult result) {
//       _connectionStatusController.add(result);
//     });
//   }

//   Stream<ConnectivityResult> get connectionStatusStream =>
//       _connectionStatusController.stream;

//   Future<void> _checkInitialConnection() async {
//     var initialStatus = await _connectivity.checkConnectivity();
//     _connectionStatusController.add(initialStatus);
//   }

//   void dispose() {
//     _connectionStatusController.close();
//   }
// }
import 'package:connectivity_plus/connectivity_plus.dart';
import 'dart:async';

class ConnectivityService {
  final Connectivity _connectivity = Connectivity();
  late StreamController<bool> _connectionStatusController;

  ConnectivityService() {
    _connectionStatusController = StreamController<bool>.broadcast();
    _checkInitialConnection();

    _connectivity.onConnectivityChanged
        .listen((List<ConnectivityResult> result) {
      final hasConnection = result.any((r) => r != ConnectivityResult.none);
      _connectionStatusController.add(hasConnection);
    });
  }

  Stream<bool> get connectionStatusStream => _connectionStatusController.stream;

  Future<void> _checkInitialConnection() async {
    final result = await _connectivity.checkConnectivity();
    final hasConnection = result.any((r) => r != ConnectivityResult.none);
    _connectionStatusController.add(hasConnection);
  }

  void dispose() {
    _connectionStatusController.close();
  }
}
