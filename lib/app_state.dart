import 'package:flutter/material.dart';

class AppState extends ChangeNotifier {
  ThemeMode themeMode = ThemeMode.system;
  Color backgroundColor = Colors.white;
  Color textColor = Colors.black;
  double textSize = 16;
  String appTitle = 'FunctionGemma UI';

  void setAppTitle(String title) {
    appTitle = title;
    notifyListeners();
  }

  void setTheme(String theme) {
    themeMode = switch (theme) {
      'dark' => ThemeMode.dark,
      'light' => ThemeMode.light,
      _ => ThemeMode.system,
    };
    notifyListeners();
  }

  void setBackgroundColor(String color) {
    backgroundColor = _parseColor(color);
    notifyListeners();
  }

  void setTextColor(String color) {
    textColor = _parseColor(color);
    notifyListeners();
  }

  void setTextSize(String size) {
    textSize = switch (size) {
      'small' => 14,
      'medium' => 16,
      'large' => 20,
      _ => 16,
    };
    notifyListeners();
  }

  Color _parseColor(String name) {
    return switch (name.toLowerCase()) {
      'red' => Colors.red,
      'blue' => Colors.blue,
      'green' => Colors.green,
      'black' => Colors.black,
      'white' => Colors.white,
      'yellow' => Colors.yellow,
      'purple' => Colors.purple,
      'orange' => Colors.orange,
      _ => Colors.white,
    };
  }
}
