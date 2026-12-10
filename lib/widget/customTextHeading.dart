import 'package:flutter/material.dart';
import 'package:folio/provider/themeProvider.dart';
import 'package:folio/provider/themeStyles.dart';
import 'package:folio/widget/adaptiveText.dart';
import 'package:provider/provider.dart';

class SectionHeader extends StatelessWidget {
  final String eyebrow;
  final String title;
  final String? subtitle;

  const SectionHeader({
    Key? key,
    required this.eyebrow,
    required this.title,
    this.subtitle,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final lightTheme = context.watch<ThemeProvider>().lightTheme;
    final palette = AppPalette.of(lightTheme);
    final isCompact = MediaQuery.of(context).size.width < 600;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          eyebrow.toUpperCase(),
          style: montserratStyle(
            color: palette.accent,
            fontSize: 12,
            fontWeight: FontWeight.w700,
            letterSpacing: 2.0,
          ),
        ),
        const SizedBox(height: 12),
        AdaptiveText(
          title,
          textAlign: TextAlign.start,
          style: montserratStyle(
            color: palette.foreground,
            fontSize: isCompact ? 30 : 40,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.8,
            height: 1.2,
          ),
        ),
        if (subtitle != null && subtitle!.isNotEmpty) ...[
          const SizedBox(height: 14),
          AdaptiveText(
            subtitle!,
            textAlign: TextAlign.start,
            style: montserratStyle(
              color: palette.secondary,
              fontSize: 16,
              fontWeight: FontWeight.w400,
              height: 1.65,
            ),
          ),
        ],
      ],
    );
  }
}

class CustomSectionHeading extends StatelessWidget {
  final String text;

  const CustomSectionHeading({Key? key, required this.text}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final lightTheme = Provider.of<ThemeProvider>(context).lightTheme;
    final palette = AppPalette.of(lightTheme);
    final width = MediaQuery.of(context).size.width;
    return AdaptiveText(
      text.trim(),
      textAlign: TextAlign.start,
      style: montserratStyle(
        fontSize: width < 600 ? 32.0 : 42.0,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.8,
        color: palette.foreground,
      ),
    );
  }
}

class CustomSectionSubHeading extends StatelessWidget {
  final String text;

  const CustomSectionSubHeading({Key? key, required this.text})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    final lightTheme = Provider.of<ThemeProvider>(context).lightTheme;
    final palette = AppPalette.of(lightTheme);
    return AdaptiveText(
      text.trim(),
      textAlign: TextAlign.start,
      style: montserratStyle(
        fontSize: 15,
        fontWeight: FontWeight.w400,
        color: palette.secondary,
        height: 1.6,
      ),
    );
  }
}
