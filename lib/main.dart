import 'dart:io';
import 'package:bricksnmix/Controller/CartController.dart';
import 'package:bricksnmix/Controller/auth_controllers/AccessController.dart';
import 'package:bricksnmix/Controller/auth_controllers/LoginController.dart';
import 'package:bricksnmix/Controller/dropdown_controller/countrystateController.dart';
import 'package:bricksnmix/Controller/profile_controller/ProfileController.dart';
import 'package:bricksnmix/Screens/OrderFlow/payment_screen.dart';
import 'package:bricksnmix/Screens/splash.dart';
import 'package:bricksnmix/domain/Hive/cartcount_items.dart';
import 'package:bricksnmix/domain/Hive/cart_item.dart';
import 'package:bricksnmix/domain/Hive/wishlist_item.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/services/firebase_services.dart';
import 'package:bricksnmix/services/session_services.dart';
import 'package:bricksnmix/translation/app_translations.dart';
import 'package:bricksnmix/utils/internet_checker/internet_checker_app.dart';
import 'package:bricksnmix/utils/notifications/notification.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hive_flutter/hive_flutter.dart';

Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  print('Handling a background message: ${message.messageId}');
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: "assets/.env");

  // Firebase initialization
  if (!kIsWeb && (Platform.isAndroid || Platform.isIOS)) {
    try {
      await Firebase.initializeApp();
      FirebaseMessaging.onBackgroundMessage(
          _firebaseMessagingBackgroundHandler);
      PushNotificationService().initialize();
      print(" Firebase initialized successfully");
    } catch (e) {
      print("⚠️ Firebase init failed: $e");
    }
  } else {
    print("⚠️ Skipping Firebase init (not supported on this platform).");
  }

  // Initialize Hive
  await Hive.initFlutter();
  Hive.registerAdapter(CartItemAdapter());
  Hive.registerAdapter(WishlistItemsAdapter());
  Hive.registerAdapter(CartCountItemsAdapter());

  await Hive.openBox('userBox');
  await Hive.openBox<CartItem>('cartBox');
  await Hive.openBox<WishlistItems>('wishlistBox');
  await Hive.openBox<CartCountItems>('cartCountBox');

  await SessionServices.initializeCartBox();

  // Setup controllers
  Get.put(LoginController());
  Get.put(AccessController());
  Get.put(CartController());
  Get.put(ProfileController());
  Get.put(CountryStateController());

  final CartController cartController = Get.find();
  final AccessController accessController = Get.find();
  cartController.loadCartCount();
  accessController.getProfileCompletionStatus();

  initializeNotifications();

  runApp(
    const InternetCheckerApp(child: MyApp()),
  );
}

// Get saved locale from Hive
Locale _getSavedLocale() {
  final box = Hive.box('userBox');
  final lang = box.get('language_code', defaultValue: 'en');

  switch (lang) {
    case 'hi':
      return const Locale('hi', 'IN');
    case 'ar':
      return const Locale('ar', 'SA');
    default:
      return const Locale('en', 'US');
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Bricksnmix',
      debugShowCheckedModeBanner: false,
      translations: AppTranslations(),
      locale: _getSavedLocale(),
      fallbackLocale: const Locale('en', 'US'),
      navigatorKey: navigatorKey,
      initialRoute: '/',
      routes: {
        '/': (context) => const Splash(),
        '/payment': (context) => const PaymentScreen(totalPrice: 10.0),
      },
      theme: ThemeData(
        primaryColor: Appcolors.pureWhite,
        scaffoldBackgroundColor: Appcolors.pureWhite,
        appBarTheme: const AppBarTheme(
          backgroundColor: Appcolors.pureWhite,
        ),
        fontFamily: GoogleFonts.poppins().fontFamily,
        useMaterial3: true,
      ),
    );
  }
}
