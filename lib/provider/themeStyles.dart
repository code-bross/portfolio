import 'package:flutter/material.dart';
import 'package:folio/constants.dart';

class AppPalette {
  final Color background;
  final Color surface;
  final Color surfaceSubtle;
  final Color border;
  final Color foreground;
  final Color secondary;
  final Color muted;
  final Color accent;
  final Color accentSoft;

  const AppPalette({
    required this.background,
    required this.surface,
    required this.surfaceSubtle,
    required this.border,
    required this.foreground,
    required this.secondary,
    required this.muted,
    required this.accent,
    required this.accentSoft,
  });

  static const AppPalette light = AppPalette(
    background: Color(0xffFAFAFB),
    surface: Color(0xffFFFFFF),
    surfaceSubtle: Color(0xffF2F2F5),
    border: Color(0xffE4E4E7),
    foreground: Color(0xff111114),
    secondary: Color(0xff52525B),
    muted: Color(0xff71717A),
    accent: kPrimaryColor,
    accentSoft: Color(0x18C0392B),
  );

  static const AppPalette dark = AppPalette(
    background: Color(0xff09090B),
    surface: Color(0xff121216),
    surfaceSubtle: Color(0xff1A1A20),
    border: Color(0xff27272F),
    foreground: Color(0xffF4F4F5),
    secondary: Color(0xffA1A1AA),
    muted: Color(0xff71717A),
    accent: Color(0xffFF7A6E),
    accentSoft: Color(0x22FF7A6E),
  );

  static AppPalette of(bool lightTheme) => lightTheme ? light : dark;
}

TextStyle montserratStyle({
  double? fontSize,
  FontWeight? fontWeight,
  Color? color,
  double? letterSpacing,
  double? height,
}) {
  return TextStyle(
    fontFamily: 'Montserrat',
    fontSize: fontSize,
    fontWeight: fontWeight,
    color: color,
    letterSpacing: letterSpacing,
    height: height,
  );
}

class ThemeStyles {
  static ThemeData themeData(bool lightTheme, BuildContext buildContext) {
    final palette = AppPalette.of(lightTheme);
    return lightTheme
        ? ThemeData(
            fontFamily: 'Montserrat',
            primarySwatch: Colors.red,
            primaryColorLight: palette.accent,
            brightness: Brightness.light,
            primaryColor: palette.accent,
            scaffoldBackgroundColor: palette.background,
            highlightColor: palette.accentSoft,
            canvasColor: palette.surface,
            colorScheme: ColorScheme.light(
              primary: palette.accent,
              surface: palette.surface,
              onSurface: palette.foreground,
            ),
          )
        : ThemeData(
            fontFamily: 'Montserrat',
            brightness: Brightness.dark,
            primarySwatch: Colors.red,
            primaryColorDark: palette.accent,
            primaryColor: palette.accent,
            scaffoldBackgroundColor: palette.background,
            highlightColor: palette.accentSoft,
            canvasColor: palette.surface,
            colorScheme: ColorScheme.dark(
              primary: palette.accent,
              surface: palette.surface,
              onSurface: palette.foreground,
            ),
          );
  }
}
