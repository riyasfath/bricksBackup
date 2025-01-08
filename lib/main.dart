import 'package:bricksnmix/Controller/CartController.dart';
import 'package:bricksnmix/Controller/LoginController.dart';
import 'package:bricksnmix/Screens/OrderFlow/payment_screen.dart';
import 'package:bricksnmix/Screens/splash.dart';
import 'package:bricksnmix/domain/Hive/cartcount_items.dart';
import 'package:bricksnmix/domain/Hive/cart_item.dart';
import 'package:bricksnmix/domain/Hive/wishlist_item.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/services/firebase_services.dart';
import 'package:bricksnmix/services/session_services.dart';
import 'package:bricksnmix/utils/internet_checker/internet_checker_app.dart';
import 'package:bricksnmix/utils/notifications/notification.dart';
import 'package:bricksnmix/utils/web_socket.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hive_flutter/hive_flutter.dart';

Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  // Handles background messages
  print('Handling a background message: ${message.messageId}');
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: "assets/.env");
  await Firebase.initializeApp();

  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
  PushNotificationService().initialize();

  // await Firebase.initializeApp();
  // FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
  //PushNotificationService().initialize();
  // options: const FirebaseOptions(
  //   apiKey: "AIzaSyCQ8l7VBFDwK0V_caD7G4XvowgB4cv2iyo",
  //   appId: "1:709349689102:android:4cc8ed0cea3a6a41fff95f",
  //   messagingSenderId: "",
  //   projectId: "bricksnmix-29854",
  //   storageBucket: "bricksnmix-29854.firebasestorage.app",
  // ),
  //);

  // Initialize Hive
  await Hive.initFlutter();
  Hive.registerAdapter(CartItemAdapter());
  Hive.registerAdapter(WishlistItemsAdapter());
  Hive.registerAdapter(CartCountItemsAdapter());

  var box = await Hive.openBox('userBox');
  await Hive.openBox<CartItem>('cartBox');
  await Hive.openBox<WishlistItems>('wishlistBox');
  await Hive.openBox<CartCountItems>('cartCountBox');

  await SessionServices.initializeCartBox();

  Get.put(LoginController());
  Get.put(CartController());
  final CartController cartController = Get.find();
  cartController.loadCartCount();

  WebSocketService.webSocket();

  initializeNotifications();
  runApp(
    const InternetCheckerApp(child: MyApp()),
  );
}

// Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
//   // Handles background messages
//   print('Handling a background message: ${message.messageId}');
// }

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Bricksnmix',
      debugShowCheckedModeBanner: false,
      navigatorKey: navigatorKey,
      initialRoute: '/',
      routes: {
        '/': (context) => const Splash(),
        '/payment': (context) => const PaymentScreen(
              totalPrice: 10.0,
            ),
      },
      theme: ThemeData(
        scaffoldBackgroundColor: Appcolors.pureWhite,
        appBarTheme: const AppBarTheme(
          backgroundColor: Appcolors.pureWhite,
        ),
        fontFamily: GoogleFonts.montserrat().fontFamily,
        useMaterial3: true,
      ),
      //home: const Splash(),
    );
  }
}
