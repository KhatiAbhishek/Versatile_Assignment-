import 'package:get/get.dart';
import 'package:latlong2/latlong.dart';

class TrackingController extends GetxController {
  var currentIndex = 0.obs;
  var eta = 0.obs;
  var isDelivered = false.obs;
  var isStarted = false.obs;

  List<LatLng> route = [
    LatLng(28.7041, 77.1025),
    LatLng(28.7050, 77.1038),
    LatLng(28.7055, 77.1050),
    LatLng(28.7065, 77.1075),
    LatLng(28.7072, 77.1095),
    LatLng(28.7080, 77.1120),
    LatLng(28.7090, 77.1150),
  ];

  LatLng get currentPosition => route[currentIndex.value];

  // Called only when tracking page opens
  void startTracking() {
    if (isStarted.value) return; // prevent double start
    isStarted.value = true;
    isDelivered.value = false;
    currentIndex.value = 0;
    eta.value = (route.length - 1) * 3;

    Future.doWhile(() async {
      await Future.delayed(const Duration(seconds: 3));
      if (currentIndex.value < route.length - 1) {
        currentIndex.value++;
        int remaining = route.length - 1 - currentIndex.value;
        eta.value = remaining * 3;
        return true;
      } else {
        isDelivered.value = true;
        return false;
      }
    });
  }

  void reset() {
    currentIndex.value = 0;
    eta.value = 0;
    isDelivered.value = false;
    isStarted.value = false;
  }
}