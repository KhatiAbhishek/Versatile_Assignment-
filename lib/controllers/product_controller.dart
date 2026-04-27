import 'package:get/get.dart';
import '../models/product_model.dart';

class ProductController extends GetxController {
  var products = <Product>[
    Product(
      id: 1,
      name: "Paracetamol 500mg",
      price: 50,
      category: "Tablets",
      emoji: "💊",
      description: "Fever & pain relief. Fast acting formula.",
    ),
    Product(
      id: 2,
      name: "Vitamin C 1000mg",
      price: 120,
      category: "Supplements",
      emoji: "🍊",
      description: "Immunity booster. Daily wellness support.",
    ),
    Product(
      id: 3,
      name: "Pain Relief Spray",
      price: 200,
      category: "Topical",
      emoji: "🩹",
      description: "Fast-acting muscle & joint relief spray.",
    ),
    Product(
      id: 4,
      name: "Cough Syrup 100ml",
      price: 90,
      category: "Syrups",
      emoji: "🥤",
      description: "Soothes dry & wet cough. Honey-based.",
    ),
    Product(
      id: 5,
      name: "Omega-3 Fish Oil",
      price: 350,
      category: "Supplements",
      emoji: "🐟",
      description: "Heart & brain health. 60 softgels.",
    ),
    Product(
      id: 6,
      name: "Antacid Tablets",
      price: 60,
      category: "Tablets",
      emoji: "🫙",
      description: "Quick relief from acidity & heartburn.",
    ),
  ].obs;
}