import 'package:flutter/material.dart';

class AppThemeprovider extends ChangeNotifier {
  // data  lma tt8er ptaser fe akter men makan hya =>your theme choose
  // ana 3rftha ezay ? lma roo 3la el main we laket en de hya lma tt8er 7taser fe el app kolo
  ThemeMode appTheme = ThemeMode.light;

  // function ele 7t8er el data de
  void changeTheme(ThemeMode newTheme) {
    if (appTheme == newTheme) {
      return;
    } else {
      appTheme = newTheme;
      notifyListeners();
    }
  }

  bool isDarkMode() {
    return appTheme == ThemeMode.dark;
  }
}
