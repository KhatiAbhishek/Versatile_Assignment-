import 'package:get/get.dart';
import '../models/product_model.dart';

class CartController extends GetxController {
  var cartItems = <Product, int>{}.obs;

  void addToCart(Product product) {
    cartItems.update(product, (value) => value + 1, ifAbsent: () => 1);
    cartItems.refresh();
  }

  void removeFromCart(Product product) {
    if (cartItems.containsKey(product)) {
      if (cartItems[product]! > 1) {
        cartItems[product] = cartItems[product]! - 1;
      } else {
        cartItems.remove(product);
      }
      cartItems.refresh();
    }
  }

  int get totalItems =>
      cartItems.values.fold(0, (sum, qty) => sum + qty);

  double get totalPrice => cartItems.entries
      .map((e) => e.key.price * e.value)
      .fold(0, (a, b) => a + b);
}