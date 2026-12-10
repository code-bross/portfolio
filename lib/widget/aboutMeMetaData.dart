import 'package:flutter/material.dart';
import 'package:folio/provider/themeProvider.dart';
import 'package:folio/provider/themeStyles.dart';
import 'package:provider/provider.dart';

class AboutMeMetaData extends StatelessWidget {
  final String data;
  final String information;
  final Alignment alignment;

  const AboutMeMetaData({
    Key? key,
    required this.data,
    required this.information,
    this.alignment = Alignment.centerLeft,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final lightTheme = Provider.of<ThemeProvider>(context).lightTheme;
    final palette = AppPalette.of(lightTheme);

    return Align(
      alignment: alignment,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            data.toUpperCase(),
            style: montserratStyle(
              fontWeight: FontWeight.w700,
              fontSize: 11,
              letterSpacing: 1.4,
              color: palette.muted,
            ),
          ),
          const SizedBox(height: 4),
          SelectableText(
            information,
            style: montserratStyle(
              fontWeight: FontWeight.w500,
              fontSize: 15,
              color: palette.foreground,
            ),
          ),
        ],
      ),
    );
  }
}
