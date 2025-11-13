import 'dart:async';
import 'dart:convert';
import 'package:bricksnmix/services/auth_storage.dart';
import 'dart:io' as io;

import 'package:bricksnmix/utils/notifications/notification.dart';

class WebSocketService {
  static const String wsUrl = 'ws://93.127.167.39:8000/ws/orders/';
  static io.WebSocket? _socket;
  static Timer? _reconnectTimer;

  static Future<void> webSocket() async {
    final token = await getToken();
    if (token == null) {
      print('No Token Found');
      return;
    }

    final headers = {
      'Authorization': 'Token $token',
    };

    try {
      print('Connecting to WebSocket...');
      _socket = await io.WebSocket.connect(wsUrl, headers: headers);

      _socket?.listen(
        (message) {
          String jsonString = message;

          Map<String, dynamic> jsonObject = jsonDecode(jsonString);
          String messageValue = jsonObject['message'];

          showNotification(messageValue);
          print("Message received: $message");
          _socket?.add('received!');
        },
        onDone: () {
          print("WebSocket closed. Attempting to reconnect...");
          _scheduleReconnect();
        },
        onError: (error) {
          print("WebSocket error: $error. Attempting to reconnect...");
          _scheduleReconnect();
        },
      );
    } catch (e) {
      print("Failed to connect: $e. Attempting to reconnect...");
      _scheduleReconnect();
    }
  }

  static void _scheduleReconnect() {
    if (_reconnectTimer != null && _reconnectTimer!.isActive) return;

    _reconnectTimer = Timer(Duration(seconds: 5), () {
      webSocket();
    });
  }

  static void disconnect() {
    _socket?.close();
    _reconnectTimer?.cancel();
    print("WebSocket manually closed.");
  }
}
