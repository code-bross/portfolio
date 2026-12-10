import 'package:flip_card/flip_card.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:folio/constants.dart';
import 'package:folio/provider/themeProvider.dart';
import 'package:folio/provider/themeStyles.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

class ServiceCard extends StatefulWidget {
  final String serviceIcon;
  final String? serviceTitle; // Nullable
  final String? serviceDescription; // Nullable
  final String? serviceLink; // Nullable
  final double cardWidth;
  final double cardHeight;
  final Widget? cardBack; // Nullable

  const ServiceCard({
    required this.serviceIcon,
    this.serviceTitle,
    this.serviceDescription,
    this.serviceLink,
    required this.cardHeight,
    required this.cardWidth,
    this.cardBack,
  });

  @override
  _ServiceCardState createState() => _ServiceCardState();
}

class _ServiceCardState extends State<ServiceCard> {
  GlobalKey<FlipCardState> cardKey = GlobalKey<FlipCardState>();
  bool isHover = false;

  @override
  Widget build(BuildContext context) {
    final lightTheme = Provider.of<ThemeProvider>(context).lightTheme;
    final palette = AppPalette.of(lightTheme);

    final BoxDecoration cardDecoration = BoxDecoration(
      color: palette.surface,
      borderRadius: BorderRadius.circular(20.0),
      border: Border.all(
        color: isHover ? palette.accent : palette.border,
        width: 1.0,
      ),
    );

    return SelectionContainer.disabled(
      child: InkWell(
        borderRadius: BorderRadius.circular(20.0),
        onTap: () {
          if (widget.serviceLink != null && widget.serviceLink!.isNotEmpty) {
            _launchURL(widget.serviceLink!);
          }
        },
        onHover: (isHovering) {
          if (isHover != isHovering) {
            setState(() {
              isHover = isHovering;
            });
            cardKey.currentState?.toggleCard();
          }
        },
        child: RepaintBoundary(
          child: FlipCard(
            flipOnTouch: kIsWeb ? false : true,
            key: cardKey,
            back: Container(
              width: widget.cardWidth,
              height: widget.cardHeight,
              padding: const EdgeInsets.all(20.0),
              decoration: cardDecoration,
              child: widget.cardBack ?? const SizedBox.shrink(),
            ),
            front: Container(
              width: widget.cardWidth,
              height: widget.cardHeight,
              padding: const EdgeInsets.all(28.0),
              decoration: cardDecoration,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 64,
                    height: 64,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: palette.surfaceSubtle,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: palette.border),
                    ),
                    child: Image.asset(
                      widget.serviceIcon,
                      fit: BoxFit.contain,
                      gaplessPlayback: true,
                    ),
                  ),
                  const SizedBox(height: 20),
                  if (widget.serviceTitle != null)
                    Text(
                      widget.serviceTitle!,
                      textAlign: TextAlign.center,
                      style: montserratStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        letterSpacing: -0.2,
                        color: palette.foreground,
                      ),
                    ),
                  if (widget.serviceDescription != null) ...[
                    const SizedBox(height: 10),
                    Expanded(
                      child: Text(
                        widget.serviceDescription!,
                        textAlign: TextAlign.center,
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                        style: montserratStyle(
                          color: palette.secondary,
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          height: 1.6,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // Launch URL function for handling external links
  void _launchURL(String url) async {
    if (await canLaunch(url)) {
      await launch(url);
    } else {
      throw 'Could not launch $url';
    }
  }
}
