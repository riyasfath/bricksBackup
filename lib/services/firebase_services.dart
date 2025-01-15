import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PushNotificationService {
  final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;

  Future<void> initialize() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    // Check if the user previously denied permission
    bool isPermissionDenied =
        prefs.getBool('notification_permission_denied') ?? false;

    // Request permission
    if (isPermissionDenied) {
      await _requestPermission(prefs); // Force permission request
    } else {
      await _handlePermission(prefs);
    }

    // Get the device token
    String? token = await _firebaseMessaging.getToken();
    print("FCM Token: $token");

    // Handle foreground messages
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      print('Message received in foreground: ${message.notification?.title}');
    });

    // Handle notification taps when the app is opened
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      print('Notification clicked: ${message.notification?.title}');
    });
  }

  Future<void> _handlePermission(SharedPreferences prefs) async {
    NotificationSettings settings = await _firebaseMessaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );

    if (settings.authorizationStatus == AuthorizationStatus.authorized) {
      print('User granted permission');
      prefs.setBool('notification_permission_denied', false); // Update status
    } else if (settings.authorizationStatus == AuthorizationStatus.denied) {
      print('User declined permission');
      prefs.setBool('notification_permission_denied', true); // Persist denial
    }
  }

  Future<void> _requestPermission(SharedPreferences prefs) async {
    NotificationSettings settings = await _firebaseMessaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );

    if (settings.authorizationStatus == AuthorizationStatus.authorized) {
      print('User granted permission');
      prefs.setBool('notification_permission_denied', false); // Update status
    } else {
      print('User declined permission');
      prefs.setBool('notification_permission_denied', true); // Persist denial
    }
  }
}
