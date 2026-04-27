import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:medicalapp/controllers/app_controller.dart';
import 'package:medicalapp/controllers/auth_controller.dart';
import 'package:medicalapp/controllers/cart_cont.dart';
import 'package:medicalapp/controllers/order_cont.dart';
import 'package:medicalapp/controllers/product_controller.dart';
import 'package:medicalapp/controllers/tracking_cont.dart';
import 'package:medicalapp/views/splash_Screen.dart';
import 'views/product_screen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
   Get.put(AuthController());
    Get.put(AppController());
    Get.put(ProductController());
    Get.put(CartController());
    Get.put(OrderController());
    Get.put(TrackingController());

    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF2563EB),
          primary: const Color(0xFF2563EB),
          secondary: const Color(0xFF10B981),
        ),
        textTheme: GoogleFonts.poppinsTextTheme(),
        useMaterial3: true,
      ),
      home: SplashScreen(),
    );
  }
}