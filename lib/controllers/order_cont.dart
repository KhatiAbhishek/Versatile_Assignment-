import 'package:get/get.dart';
import 'package:medicalapp/controllers/app_controller.dart';
import 'package:medicalapp/controllers/cart_cont.dart';
import 'package:medicalapp/controllers/tracking_cont.dart';
import '../views/tracking_screen.dart';

class OrderController extends GetxController {
  var orderId = "".obs;

  void placeOrder() {
    final cartController = Get.find<CartController>();
    final trackingController = Get.find<TrackingController>();
    final appController = Get.find<AppController>();

    // Generate order ID
    orderId.value =
        "ORD-${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}";

    // Reset tracking state before starting fresh
    trackingController.reset();

    // Clear cart
    cartController.cartItems.clear();

    // Mark app as tracking
    appController.startTracking();

    Get.to(() => TrackingScreen(), transition: Transition.rightToLeft);
  }
}