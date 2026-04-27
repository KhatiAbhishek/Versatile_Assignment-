import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../controllers/auth_controller.dart';
import 'setup_screen.dart';

class ProfileScreen extends StatelessWidget {
  final auth = Get.find<AuthController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F4FF),
      body: Obx(() {
        final name = auth.userName.value.isNotEmpty
            ? auth.userName.value
            : "User";
        final email = auth.userEmail.value;
        final phone = auth.userPhone.value;
        final address = auth.userAddress.value;
        final city = auth.userCity.value;
        final pincode = auth.userPincode.value;
        final identifier = email.isNotEmpty ? email : phone;

        return CustomScrollView(
          slivers: [
            // Header
            SliverToBoxAdapter(
              child: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFF1E3A5F), Color(0xFF2563EB)],
                  ),
                  borderRadius: BorderRadius.vertical(
                      bottom: Radius.circular(32)),
                ),
                padding: EdgeInsets.fromLTRB(
                    24,
                    MediaQuery.of(context).padding.top + 20,
                    24,
                    30),
                child: Column(
                  children: [
                    // Avatar
                    Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.15),
                        shape: BoxShape.circle,
                        border: Border.all(
                            color: Colors.white.withOpacity(0.4),
                            width: 2.5),
                      ),
                      child: Center(
                        child: Text(
                          name.isNotEmpty
                              ? name[0].toUpperCase()
                              : "U",
                          style: GoogleFonts.poppins(
                            color: Colors.white,
                            fontSize: 32,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    Text(
                      name,
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      identifier,
                      style: GoogleFonts.poppins(
                          color: Colors.white60, fontSize: 13),
                    ),
                    const SizedBox(height: 18),
                    // Stats row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _statChip("🏥", "MediShop", "Member"),
                        _statChip("🚀", "Fast", "Delivery"),
                        _statChip("🔒", "100%", "Secure"),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            SliverPadding(
              padding: const EdgeInsets.all(20),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  // Personal info card
                  _sectionTitle("Personal Information"),
                  const SizedBox(height: 10),
                  _infoCard([
                    _infoRow(Icons.person_outline_rounded, "Full Name", name),
                    if (phone.isNotEmpty)
                      _infoRow(Icons.phone_outlined, "Phone", phone),
                    if (email.isNotEmpty)
                      _infoRow(Icons.email_outlined, "Email", email),
                  ]),

                  const SizedBox(height: 20),
                  _sectionTitle("Delivery Address"),
                  const SizedBox(height: 10),
                  _infoCard([
                    if (address.isNotEmpty)
                      _infoRow(Icons.home_outlined, "Address", address),
                    if (city.isNotEmpty)
                      _infoRow(
                          Icons.location_city_outlined, "City", city),
                    if (pincode.isNotEmpty)
                      _infoRow(
                          Icons.pin_drop_outlined, "Pincode", pincode),
                    if (address.isEmpty && city.isEmpty)
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 12),
                        child: Text("No address saved yet.",
                            style: GoogleFonts.poppins(
                                color: Colors.grey, fontSize: 13)),
                      ),
                  ]),

                  const SizedBox(height: 20),
                  _sectionTitle("Account"),
                  const SizedBox(height: 10),

                  // Edit profile button
                  _actionTile(
                    icon: Icons.edit_outlined,
                    iconColor: const Color(0xFF2563EB),
                    bg: const Color(0xFFEEF2FF),
                    title: "Edit Profile & Address",
                    subtitle: "Update your name and delivery details",
                    onTap: () => Get.to(
                        () => const SetupScreen(isEditing: true),
                        transition: Transition.rightToLeft),
                  ),
                  const SizedBox(height: 10),

                  // App info
                  _infoCard([
                    _infoRow(Icons.info_outline_rounded, "App Version",
                        "1.0.0"),
                    _infoRow(
                        Icons.support_agent_outlined, "Support", "help@medishop.in"),
                    _infoRow(Icons.verified_outlined, "Medicines",
                        "100% Genuine & Licensed"),
                  ]),

                  const SizedBox(height: 20),
                  _sectionTitle("Danger Zone"),
                  const SizedBox(height: 10),

                  // Logout
                  _actionTile(
                    icon: Icons.logout_rounded,
                    iconColor: Colors.orange[700]!,
                    bg: Colors.orange[50]!,
                    title: "Logout",
                    subtitle: "You can log back in anytime",
                    onTap: () => _confirmAction(
                      context,
                      title: "Logout?",
                      message: "You'll need to login again to access your account.",
                      confirmLabel: "Logout",
                      confirmColor: Colors.orange[700]!,
                      onConfirm: () => auth.logout(),
                    ),
                  ),
                  const SizedBox(height: 10),

                  // Delete account
                  _actionTile(
                    icon: Icons.delete_forever_outlined,
                    iconColor: Colors.red[600]!,
                    bg: Colors.red[50]!,
                    title: "Delete Account",
                    subtitle: "Permanently removes all your data",
                    onTap: () => _confirmAction(
                      context,
                      title: "Delete Account?",
                      message:
                          "This will permanently delete your account and all saved data. This cannot be undone.",
                      confirmLabel: "Delete",
                      confirmColor: Colors.red[600]!,
                      onConfirm: () => auth.deleteAccount(),
                    ),
                  ),

                  const SizedBox(height: 40),
                ]),
              ),
            ),
          ],
        );
      }),
    );
  }

  Widget _statChip(String emoji, String top, String bottom) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.12),
        borderRadius: BorderRadius.circular(14),
        border:
            Border.all(color: Colors.white.withOpacity(0.2)),
      ),
      child: Column(
        children: [
          Text(emoji, style: const TextStyle(fontSize: 18)),
          const SizedBox(height: 2),
          Text(top,
              style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w600)),
          Text(bottom,
              style: GoogleFonts.poppins(
                  color: Colors.white60, fontSize: 10)),
        ],
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Text(title,
        style: GoogleFonts.poppins(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: Colors.grey[600],
            letterSpacing: 0.4));
  }

  Widget _infoCard(List<Widget> children) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 2))
        ],
      ),
      child: Column(children: children),
    );
  }

  Widget _infoRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: const Color(0xFFEEF2FF),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, size: 18, color: const Color(0xFF2563EB)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label,
                    style: GoogleFonts.poppins(
                        fontSize: 11,
                        color: Colors.grey[500],
                        fontWeight: FontWeight.w500)),
                Text(value,
                    style: GoogleFonts.poppins(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF1E3A5F))),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _actionTile({
    required IconData icon,
    required Color iconColor,
    required Color bg,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, 2))
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                  color: bg, borderRadius: BorderRadius.circular(12)),
              child: Icon(icon, color: iconColor, size: 22),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                          color: const Color(0xFF1E3A5F))),
                  Text(subtitle,
                      style: GoogleFonts.poppins(
                          color: Colors.grey[500], fontSize: 11)),
                ],
              ),
            ),
            Icon(Icons.chevron_right_rounded,
                color: Colors.grey[300], size: 22),
          ],
        ),
      ),
    );
  }

  void _confirmAction(
    BuildContext context, {
    required String title,
    required String message,
    required String confirmLabel,
    required Color confirmColor,
    required VoidCallback onConfirm,
  }) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(title,
            style: GoogleFonts.poppins(
                fontWeight: FontWeight.w700,
                color: const Color(0xFF1E3A5F))),
        content: Text(message,
            style: GoogleFonts.poppins(
                color: Colors.grey[600], fontSize: 13)),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: Text("Cancel",
                style: GoogleFonts.poppins(color: Colors.grey)),
          ),
          ElevatedButton(
            onPressed: () {
              Get.back();
              onConfirm();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: confirmColor,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10)),
              elevation: 0,
            ),
            child: Text(confirmLabel,
                style: GoogleFonts.poppins(
                    color: Colors.white, fontWeight: FontWeight.w600)),
          ),
        ],
      ),
    );
  }
}