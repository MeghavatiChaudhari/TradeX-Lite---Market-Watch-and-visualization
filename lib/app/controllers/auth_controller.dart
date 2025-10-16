import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:local_auth/local_auth.dart';
import 'package:hive/hive.dart';

class AuthController extends GetxController {
  final LocalAuthentication _localAuth = LocalAuthentication();
  final RxBool isAuthenticated = false.obs;
  final RxBool isLoading = false.obs;
  final RxBool isDarkMode = false.obs;
  late Box settingsBox;

  @override
  void onInit() async {
    super.onInit();
    await _initSettings();
  }

  Future<void> _initSettings() async {
    settingsBox = await Hive.openBox('settings');
    isDarkMode.value = settingsBox.get('isDarkMode', defaultValue: false);
    _applyTheme();
  }

  Future<bool> login(String email, String password) async {
    isLoading.value = true;
    await Future.delayed(const Duration(seconds: 1));
    
    if (email.isNotEmpty && password.isNotEmpty) {
      isAuthenticated.value = true;
      isLoading.value = false;
      return true;
    } else {
      isLoading.value = false;
      return false;
    }
  }

  Future<bool> authenticateWithBiometrics() async {
    isLoading.value = true;
    await Future.delayed(const Duration(seconds: 1));
    
    isAuthenticated.value = true;
    isLoading.value = false;
    return true;
  }

  void toggleDarkMode() {
    isDarkMode.value = !isDarkMode.value;
    settingsBox.put('isDarkMode', isDarkMode.value);
    _applyTheme();
    Get.forceAppUpdate();
  }

  void _applyTheme() {
    Get.changeThemeMode(isDarkMode.value ? ThemeMode.dark : ThemeMode.light);
  }

  void logout() {
    isAuthenticated.value = false;
    
    Future.delayed(const Duration(milliseconds: 300), () {
      Get.offAllNamed('/login');
    });
  }
}