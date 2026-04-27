import 'package:get/get.dart';
import 'package:medicalapp/views/login_screen.dart';
import 'package:medicalapp/views/main_screen.dart';
import 'package:medicalapp/views/setup_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';


class AuthController extends GetxController {
  var isLoggedIn = false.obs;
  var hasProfile = false.obs;

  // Current user data
  var userName = ''.obs;
  var userEmail = ''.obs;
  var userPhone = ''.obs;
  var userAddress = ''.obs;
  var userCity = ''.obs;
  var userPincode = ''.obs;

  @override
  void onInit() {
    super.onInit();
    _loadSession();
  }

  Future<void> _loadSession() async {
    final prefs = await SharedPreferences.getInstance();
    isLoggedIn.value = prefs.getBool('isLoggedIn') ?? false;
    hasProfile.value = prefs.getBool('hasProfile') ?? false;
    userName.value = prefs.getString('userName') ?? '';
    userEmail.value = prefs.getString('userEmail') ?? '';
    userPhone.value = prefs.getString('userPhone') ?? '';
    userAddress.value = prefs.getString('userAddress') ?? '';
    userCity.value = prefs.getString('userCity') ?? '';
    userPincode.value = prefs.getString('userPincode') ?? '';
  }

  Future<String?> signUp(String identifier, String password) async {
    final prefs = await SharedPreferences.getInstance();
    final existing = prefs.getString('account_$identifier');
    if (existing != null) return 'Account already exists. Please login.';

    await prefs.setString('account_$identifier', password);
    await prefs.setString('current_identifier', identifier);
    await prefs.setBool('isLoggedIn', true);
    await prefs.setBool('hasProfile', false);

    // Detect email vs phone
    if (identifier.contains('@')) {
      userEmail.value = identifier;
      await prefs.setString('userEmail', identifier);
    } else {
      userPhone.value = identifier;
      await prefs.setString('userPhone', identifier);
    }

    isLoggedIn.value = true;
    hasProfile.value = false;
    return null; // null = success
  }

  Future<String?> login(String identifier, String password) async {
    final prefs = await SharedPreferences.getInstance();
    final stored = prefs.getString('account_$identifier');
    if (stored == null) return 'No account found. Please sign up first.';
    if (stored != password) return 'Incorrect password. Please try again.';

    await prefs.setString('current_identifier', identifier);
    await prefs.setBool('isLoggedIn', true);

    // Reload profile
    await _loadSession();
    isLoggedIn.value = true;
    return null;
  }

  Future<void> saveProfile({
    required String name,
    required String phone,
    required String address,
    required String city,
    required String pincode,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('userName', name);
    await prefs.setString('userPhone', phone);
    await prefs.setString('userAddress', address);
    await prefs.setString('userCity', city);
    await prefs.setString('userPincode', pincode);
    await prefs.setBool('hasProfile', true);

    userName.value = name;
    userPhone.value = phone;
    userAddress.value = address;
    userCity.value = city;
    userPincode.value = pincode;
    hasProfile.value = true;
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isLoggedIn', false);
    isLoggedIn.value = false;
    Get.offAll(() => LoginScreen(), transition: Transition.leftToRight);
  }

  Future<void> deleteAccount() async {
    final prefs = await SharedPreferences.getInstance();
    final identifier = prefs.getString('current_identifier') ?? '';
    await prefs.remove('account_$identifier');
    await prefs.remove('current_identifier');
    await prefs.setBool('isLoggedIn', false);
    await prefs.setBool('hasProfile', false);
    await prefs.remove('userName');
    await prefs.remove('userEmail');
    await prefs.remove('userPhone');
    await prefs.remove('userAddress');
    await prefs.remove('userCity');
    await prefs.remove('userPincode');

    isLoggedIn.value = false;
    hasProfile.value = false;
    userName.value = '';
    userEmail.value = '';
    userPhone.value = '';
    userAddress.value = '';
    userCity.value = '';
    userPincode.value = '';

    Get.offAll(() => LoginScreen(), transition: Transition.leftToRight);
  }

  void navigateAfterAuth() {
    if (hasProfile.value) {
      Get.offAll(() => MainScreen(), transition: Transition.rightToLeft);
    } else {
      Get.offAll(() => SetupScreen(), transition: Transition.rightToLeft);
    }
  }
}