import 'package:flutter/foundation.dart';
import 'package:folio/provider/themePreference.dart';

class ThemeProvider extends ChangeNotifier {
  final ThemePreference darkThemePref = ThemePreference();

  // App theme
  bool _lightTheme = false;
  bool get lightTheme => _lightTheme;

  set lightTheme(bool value) {
    if (_lightTheme == value) return;
    _lightTheme = value;
    _updateTheme(value);
    notifyListeners();
  }

  // Update the theme asynchronously
  Future<void> _updateTheme(bool value) async {
    await darkThemePref.setDarkTheme(value);
  }
}
