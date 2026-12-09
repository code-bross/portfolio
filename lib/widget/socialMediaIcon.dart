import 'package:flutter/material.dart';
import 'package:folio/provider/themeProvider.dart';
import 'package:folio/provider/themeStyles.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

class SocialMediaIconBtn extends StatefulWidget {
  final FaIconData icon;
  final String socialLink;
  final double height;
  final double horizontalPadding;

  SocialMediaIconBtn({
    required this.icon,
    required this.socialLink,
    required this.height,
    required this.horizontalPadding,
  });

  @override
  State<SocialMediaIconBtn> createState() => _SocialMediaIconBtnState();
}

class _SocialMediaIconBtnState extends State<SocialMediaIconBtn> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final lightTheme = Provider.of<ThemeProvider>(context).lightTheme;
    final palette = AppPalette.of(lightTheme);
    final iconSize = widget.height.clamp(16.0, 22.0);

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: widget.horizontalPadding),
      child: Material(
        color: _hovered ? palette.accentSoft : palette.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(
            color: _hovered ? palette.accent : palette.border,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () => _launchURL(widget.socialLink),
          onHover: (value) {
            if (_hovered != value) setState(() => _hovered = value);
          },
          child: SizedBox(
            width: 44,
            height: 44,
            child: Center(
              child: FaIcon(
                widget.icon,
                size: iconSize,
                color: _hovered ? palette.accent : palette.foreground,
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _launchURL(String url) async {
    if (await canLaunch(url)) {
      await launch(url);
    } else {
      throw 'Could not launch $url';
    }
  }
}
