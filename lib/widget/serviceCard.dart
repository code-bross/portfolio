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
    final _themeProvider = Provider.of<ThemeProvider>(context);
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;

    final bool lightTheme = _themeProvider.lightTheme;
    final BoxDecoration cardDecoration = BoxDecoration(
      color: lightTheme ? Colors.white : Colors.grey[900],
      borderRadius: BorderRadius.circular(8.0),
      border: Border.all(
        color: isHover
            ? kPrimaryColor
            : (lightTheme ? const Color(0xffe5e5e5) : const Color(0xff333333)),
        width: isHover ? 2.0 : 1.0,
      ),
      boxShadow: isHover
          ? [
              BoxShadow(
                color: kPrimaryColor.withAlpha(60),
                blurRadius: 4.0,
                offset: const Offset(0.0, 2.0),
              )
            ]
          : null,
    );

    return SelectionContainer.disabled(
      child: InkWell(
        onTap: () {
          // Open the service link if available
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
            padding: EdgeInsets.symmetric(vertical: 8.0, horizontal: 12.0),
            decoration: cardDecoration,
            child: widget.cardBack ?? Container(), // Default to an empty container if no back widget provided
          ),
          front: Container(
            width: widget.cardWidth,
            height: widget.cardHeight,
            padding: EdgeInsets.symmetric(vertical: 8.0, horizontal: 12.0),
            decoration: cardDecoration,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                widget.serviceIcon,
                height: height * 0.125,
                gaplessPlayback: true,
              ),
              SizedBox(
                height: height * 0.02,
              ),
              if (widget.serviceTitle != null)
                Text(
                  widget.serviceTitle!,
                  textAlign: TextAlign.center,
                  style: montserratStyle(
                    fontSize: height * 0.022,
                    letterSpacing: 2.0,
                    fontWeight: FontWeight.w500,
                    color: _themeProvider.lightTheme ? Colors.black : Colors.white,
                  ),
                ),
              // Display the description if available
              if (widget.serviceDescription != null)
                SizedBox(
                  height: height * 0.01,
                ),
              if (widget.serviceDescription != null)
                Expanded(
                  child: Text(
                    widget.serviceDescription!,
                    textAlign: TextAlign.center,
                    style: montserratStyle(
                      color: _themeProvider.lightTheme
                          ? Colors.black
                          : Colors.white,
                      fontSize: height * 0.015,
                      letterSpacing: 2.0,
                      fontWeight: FontWeight.w200,
                      height: width < 900 ? 1.5 : 1.8,
                    ),
                  ),
                ),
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
