import 'package:bricksnmix/Screens/splash.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ScreenNoInternet extends StatelessWidget {
  const ScreenNoInternet({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.signal_wifi_statusbar_connected_no_internet_4_rounded,
              color: Colors.white,
              size: 90,
            ),
            const SizedBox(height: 30),
            Text(
              'No internet connection!'.tr,
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(
              height: 5,
            ),
            Text(
              'Please check your network connection.'.tr,
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(
              height: 20,
            ),
            InkWell(
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 8),
                width: 122,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.white),
                  borderRadius: BorderRadius.circular(2),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(right: 5),
                      child: Icon(
                        Icons.refresh,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                    Text(
                      'TRY AGAIN'.tr,
                      style:
                          TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    SizedBox(
                      width: 5,
                    )
                  ],
                ),
              ),
              onTap: () => Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(builder: (context) => const Splash()),
                (route) => false,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
