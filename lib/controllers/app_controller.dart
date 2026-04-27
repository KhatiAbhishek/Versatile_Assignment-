import 'package:get/get.dart';

enum AppState { browsing, tracking, delivered }

class AppController extends GetxController {
  var appState = AppState.browsing.obs;

  bool get isBrowsing => appState.value == AppState.browsing;
  bool get isTracking => appState.value == AppState.tracking;
  bool get isDelivered => appState.value == AppState.delivered;

  void startTracking() => appState.value = AppState.tracking;
  void setDelivered() => appState.value = AppState.delivered;
  void reset() => appState.value = AppState.browsing;
}