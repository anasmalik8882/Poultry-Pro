import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ThemeController extends GetxController {
  RxString currentTheme = 'system'.obs;

  // For Changing Theme Mode
  ThemeMode get themeMode {
    if (currentTheme.value == 'light') {
      return ThemeMode.light;
    } else if (currentTheme.value == 'dark') {
      return ThemeMode.dark;
    } else {
      return ThemeMode.system;
    }
  }

  // Set Theme Light or Dark
  switchTheme(theme) async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    await preferences.setString('theme', theme);
    currentTheme.value = theme;
  }

  // Fetch Current Theme Mode
  getCurrentTheme() async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    currentTheme.value = preferences.getString('theme') ?? 'system';
  }
}
