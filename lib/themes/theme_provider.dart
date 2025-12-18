// ignore_for_file: unused_field, prefer_final_fields, non_constant_identifier_names

import 'package:flutter/material.dart';
import 'package:gamesapp/themes/darkmode.dart';
import 'package:gamesapp/themes/lightmode.dart';

class ThemeProvider with ChangeNotifier {
  ThemeData _themedata = lightmode;

  ThemeData get themeData => _themedata;

  bool get isDarkMode => _themedata == darkmode;

  set themeData(ThemeData themeData) {
    _themedata = themeData;
    notifyListeners();
  }

  void toggleTheme() {
    if (_themedata == lightmode) {
      themeData = darkmode;
    } else {
      themeData = lightmode;
    }
  }
}
