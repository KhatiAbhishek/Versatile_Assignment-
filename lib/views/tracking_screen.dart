import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:latlong2/latlong.dart';
import 'package:medicalapp/controllers/app_controller.dart';
import 'package:medicalapp/controllers/order_cont.dart';
import 'package:medicalapp/controllers/tracking_cont.dart';
import 'product_screen.dart';

class TrackingScreen extends StatefulWidget {
  @override
  State<TrackingScreen> createState() => _TrackingScreenState();
}

class _TrackingScreenState extends State<TrackingScreen> {
  final controller = Get.find<TrackingController>();
  final orderController = Get.find<OrderController>();
  final appController = Get.find<AppController>();

  @override
  void initState() {
    super.initState();
    // Start tracking the moment this page opens
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.startTracking();

      // Watch for delivery completion
      ever(controller.isDelivered, (bool delivered) {
        if (delivered) {
          appController.setDelivered();
        }
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F4FF),
      body: Obx(() {
        final isDelivered = controller.isDelivered.value;
        final eta = controller.eta.value;
        final progress = controller.currentIndex.value /
            (controller.route.length - 1).clamp(1, 999);

        return Stack(
          children: [
            // ── Map ──
            FlutterMap(
              options: MapOptions(
                center: controller.currentPosition,
                zoom: 15.5,
              ),
              children: [
                TileLayer(
                  urlTemplate:
                      "https://tile.openstreetmap.org/{z}/{x}/{y}.png",
                ),
                PolylineLayer(
                  polylines: [
                    Polyline(
                      points: controller.route,
                      strokeWidth: 5,
                      color: const Color(0xFF2563EB),
                    ),
                  ],
                ),
                MarkerLayer(
                  markers: [
                    // Warehouse
                    Marker(
                      point: controller.route.first,
                      width: 48,
                      height: 48,
                      child: Container(
                        decoration: BoxDecoration(
                          color: const Color(0xFF1E3A5F),
                          shape: BoxShape.circle,
                          border:
                              Border.all(color: Colors.white, width: 2),
                        ),
                        child: const Icon(Icons.store_rounded,
                            color: Colors.white, size: 22),
                      ),
                    ),
                    // Destination
                    Marker(
                      point: controller.route.last,
                      width: 48,
                      height: 48,
                      child: Container(
                        decoration: BoxDecoration(
                          color: isDelivered
                              ? const Color(0xFF10B981)
                              : Colors.orange,
                          shape: BoxShape.circle,
                          border:
                              Border.all(color: Colors.white, width: 2),
                        ),
                        child: Icon(
                          isDelivered
                              ? Icons.check_rounded
                              : Icons.home_rounded,
                          color: Colors.white,
                          size: 22,
                        ),
                      ),
                    ),
                    // Delivery agent (hide after delivered)
                    if (!isDelivered)
                      Marker(
                        point: controller.currentPosition,
                        width: 52,
                        height: 52,
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                            border: Border.all(
                                color: const Color(0xFF2563EB),
                                width: 3),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.15),
                                blurRadius: 8,
                              )
                            ],
                          ),
                          child: const Icon(Icons.delivery_dining,
                              color: Color(0xFF2563EB), size: 26),
                        ),
                      ),
                  ],
                ),
              ],
            ),

            // ── Top Bar ──
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () => Get.back(),
                      child: Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                                color: Colors.black.withOpacity(0.1),
                                blurRadius: 8),
                          ],
                        ),
                        child: const Icon(Icons.arrow_back_ios_new,
                            size: 18, color: Color(0xFF1E3A5F)),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 8),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              blurRadius: 8),
                        ],
                      ),
                      child: Text(
                        "Order #${orderController.orderId.value}",
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFF1E3A5F),
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // ── Bottom Card ──
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius:
                      BorderRadius.vertical(top: Radius.circular(24)),
                ),
                child: isDelivered
                    ? _DeliveredCard(
                        onBackToShop: () {
                          // Reset everything and go to product screen
                          controller.reset();
                          appController.reset();
                          Get.offAll(
                            () => ProductScreen(),
                            transition: Transition.leftToRight,
                          );
                        },
                      )
                    : _TrackingCard(
                        eta: eta,
                        progress: progress,
                      ),
              ),
            ),
          ],
        );
      }),
    );
  }
}

class _TrackingCard extends StatelessWidget {
  final int eta;
  final double progress;
  const _TrackingCard({required this.eta, required this.progress});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: const Color(0xFF2563EB).withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.delivery_dining,
                  color: Color(0xFF2563EB)),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Out for Delivery",
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF1E3A5F),
                      fontSize: 15,
                    ),
                  ),
                  Text(
                    "Your medicines are on the way 🏍️",
                    style: GoogleFonts.poppins(
                        color: Colors.grey[500], fontSize: 12),
                  ),
                ],
              ),
            ),
            Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: const Color(0xFF10B981).withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                eta > 0 ? "~${eta}s" : "Arriving!",
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFF10B981),
                  fontSize: 13,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: LinearProgressIndicator(
            value: progress,
            minHeight: 8,
            backgroundColor: Colors.grey[200],
            valueColor: const AlwaysStoppedAnimation<Color>(
                Color(0xFF2563EB)),
          ),
        ),
        const SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                const Icon(Icons.store_rounded,
                    size: 14, color: Colors.grey),
                const SizedBox(width: 4),
                Text("Warehouse",
                    style: GoogleFonts.poppins(
                        fontSize: 11, color: Colors.grey)),
              ],
            ),
            Row(
              children: [
                Text("Your Home",
                    style: GoogleFonts.poppins(
                        fontSize: 11, color: Colors.grey)),
                const SizedBox(width: 4),
                const Icon(Icons.home_rounded,
                    size: 14, color: Colors.grey),
              ],
            ),
          ],
        ),
      ],
    );
  }
}

class _DeliveredCard extends StatelessWidget {
  final VoidCallback onBackToShop;
  const _DeliveredCard({required this.onBackToShop});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Text("✅", style: TextStyle(fontSize: 40)),
        const SizedBox(height: 8),
        Text(
          "Order Delivered!",
          style: GoogleFonts.poppins(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: const Color(0xFF10B981),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          "Your medicines have arrived safely.",
          style: GoogleFonts.poppins(
              color: Colors.grey[500], fontSize: 13),
        ),
        const SizedBox(height: 20),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: onBackToShop,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF2563EB),
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14)),
              elevation: 0,
            ),
            child: Text(
              "Back to Shop 🛍️",
              style: GoogleFonts.poppins(
                  color: Colors.white, fontWeight: FontWeight.w600),
            ),
          ),
        ),
      ],
    );
  }
}