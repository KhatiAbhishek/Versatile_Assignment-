import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../controllers/auth_controller.dart';
import 'main_screen.dart';

class SetupScreen extends StatefulWidget {
  final bool isEditing;
  const SetupScreen({this.isEditing = false});

  @override
  State<SetupScreen> createState() => _SetupScreenState();
}

class _SetupScreenState extends State<SetupScreen> {
  final auth = Get.find<AuthController>();

  final nameCtrl = TextEditingController();
  final phoneCtrl = TextEditingController();
  final addressCtrl = TextEditingController();
  final cityCtrl = TextEditingController();
  final pincodeCtrl = TextEditingController();
  bool loading = false;

  @override
  void initState() {
    super.initState();
    if (widget.isEditing) {
      nameCtrl.text = auth.userName.value;
      phoneCtrl.text = auth.userPhone.value;
      addressCtrl.text = auth.userAddress.value;
      cityCtrl.text = auth.userCity.value;
      pincodeCtrl.text = auth.userPincode.value;
    }
  }

  @override
  void dispose() {
    nameCtrl.dispose();
    phoneCtrl.dispose();
    addressCtrl.dispose();
    cityCtrl.dispose();
    pincodeCtrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (nameCtrl.text.trim().isEmpty ||
        addressCtrl.text.trim().isEmpty ||
        cityCtrl.text.trim().isEmpty) {
      Get.snackbar("", "Please fill in all required fields.",
          titleText: const SizedBox.shrink(),
          messageText: Text("Please fill in all required fields.",
              style: GoogleFonts.poppins(color: Colors.white)),
          backgroundColor: Colors.red[400],
          snackPosition: SnackPosition.TOP,
          margin: const EdgeInsets.all(16),
          borderRadius: 12);
      return;
    }
    setState(() => loading = true);
    await auth.saveProfile(
      name: nameCtrl.text.trim(),
      phone: phoneCtrl.text.trim(),
      address: addressCtrl.text.trim(),
      city: cityCtrl.text.trim(),
      pincode: pincodeCtrl.text.trim(),
    );
    setState(() => loading = false);

    if (widget.isEditing) {
      Get.back();
      Get.snackbar("", "Profile updated!",
          titleText: const SizedBox.shrink(),
          messageText: Text("Profile updated successfully.",
              style: GoogleFonts.poppins(color: Colors.white)),
          backgroundColor: const Color(0xFF10B981),
          snackPosition: SnackPosition.TOP,
          margin: const EdgeInsets.all(16),
          borderRadius: 12);
    } else {
      Get.offAll(() => MainScreen(), transition: Transition.rightToLeft);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F4FF),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (widget.isEditing)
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
                            color: Colors.black.withOpacity(0.06),
                            blurRadius: 8)
                      ],
                    ),
                    child: const Icon(Icons.arrow_back_ios_new,
                        size: 18, color: Color(0xFF1E3A5F)),
                  ),
                ),
              if (widget.isEditing) const SizedBox(height: 20),

              // Header
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF1E3A5F), Color(0xFF2563EB)],
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.isEditing ? "✏️ Edit Profile" : "👋 Welcome!",
                      style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      widget.isEditing
                          ? "Update your delivery details below."
                          : "Let's set up your profile to get started with fast medicine delivery.",
                      style: GoogleFonts.poppins(
                          color: Colors.white70, fontSize: 13),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              _sectionLabel("Personal Info"),
              const SizedBox(height: 12),
              _field(nameCtrl, "Full Name *", Icons.person_outline_rounded),
              const SizedBox(height: 12),
              _field(phoneCtrl, "Phone Number", Icons.phone_outlined,
                  keyboardType: TextInputType.phone,      inputFormatters: [
      FilteringTextInputFormatter.digitsOnly, 
      LengthLimitingTextInputFormatter(10),    
    ],
                    ),

              const SizedBox(height: 20),
              _sectionLabel("Delivery Address"),
              const SizedBox(height: 12),
              _field(
                  addressCtrl, "House / Flat / Street *", Icons.home_outlined,
                  maxLines: 2),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                      child: _field(
                          cityCtrl, "City *", Icons.location_city_outlined)),
                  const SizedBox(width: 12),
                  Expanded(
                      child: _field(pincodeCtrl, "Pincode",
                          Icons.pin_drop_outlined,
                          keyboardType: TextInputType.number,
                           inputFormatters: [
      FilteringTextInputFormatter.digitsOnly, 
      LengthLimitingTextInputFormatter(6),    
    ],
                          
                          )),
                ],
              ),

              const SizedBox(height: 28),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: loading ? null : _save,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF2563EB),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14)),
                    elevation: 0,
                  ),
                  child: loading
                      ? const SizedBox(
                          width: 22,
                          height: 22,
                          child: CircularProgressIndicator(
                              strokeWidth: 2.5,
                              valueColor: AlwaysStoppedAnimation<Color>(
                                  Colors.white)),
                        )
                      : Text(
                          widget.isEditing ? "Save Changes" : "Continue →",
                          style: GoogleFonts.poppins(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                              fontSize: 15),
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _sectionLabel(String label) {
    return Text(label,
        style: GoogleFonts.poppins(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: Colors.grey[600],
            letterSpacing: 0.5));
  }

  Widget _field(TextEditingController ctrl, String hint, IconData icon,
      {TextInputType keyboardType = TextInputType.text, int maxLines = 1, List<TextInputFormatter>? inputFormatters,}) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 8,
              offset: const Offset(0, 2))
        ],
      ),
      child: TextField(
        controller: ctrl,
        keyboardType: keyboardType,
        maxLines: maxLines,
          inputFormatters: inputFormatters, 
        style: GoogleFonts.poppins(fontSize: 14, color: const Color(0xFF1E3A5F)),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: GoogleFonts.poppins(color: Colors.grey[400], fontSize: 13),
          prefixIcon: Icon(icon, color: const Color(0xFF2563EB), size: 20),
          border: InputBorder.none,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        ),
      ),
    );
  }
}