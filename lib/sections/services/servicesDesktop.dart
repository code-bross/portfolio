import 'package:flip_card/flip_card.dart';
import 'package:flutter/material.dart';
import 'package:folio/animations/bottomAnimation.dart';
import 'package:folio/provider/themeProvider.dart';
import 'package:folio/provider/themeStyles.dart';
import 'package:folio/widget/adaptiveText.dart';
import 'package:folio/widget/customBtn.dart';
import 'package:folio/widget/customTextHeading.dart';
import 'package:folio/widget/serviceCard.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:folio/constants.dart';
import 'package:provider/provider.dart';

class ServiceDesktop extends StatefulWidget {
  @override
  _ServiceDesktopState createState() => _ServiceDesktopState();
}

class _ServiceDesktopState extends State<ServiceDesktop> {
  GlobalKey<FlipCardState> cardKey = GlobalKey<FlipCardState>();

  @override
  Widget build(BuildContext context) {
    final _themeProvider = Provider.of<ThemeProvider>(context);
    final palette = AppPalette.of(_themeProvider.lightTheme);
    final size = MediaQuery.of(context).size;

    return Container(
      width: double.infinity,
      color: palette.background,
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 72),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final width = constraints.maxWidth;
              final columns = width >= 960 ? 3 : 2;
              const gap = 24.0;
              final cardWidth = (width - gap * (columns - 1)) / columns;

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SectionHeader(
                    eyebrow: "EXPERTISE",
                    title: "What I Do",
                    subtitle:
                        "Android Native, Cross-platform via Flutter, and CI/CD automation.",
                  ),
                  const SizedBox(height: 36),
                  Wrap(
                    spacing: gap,
                    runSpacing: gap,
                    children: [
                      for (final section in serviceSections)
                        WidgetAnimator(
                          child: ServiceCard(
                            cardWidth: cardWidth,
                            cardHeight: 300,
                            serviceIcon: section.icon,
                            serviceTitle: section.title,
                            serviceDescription: section.description,
                            serviceLink: section.link,
                            cardBack: ServiceCardBackWidget(
                              serviceSectionModel: section,
                              themeProvider: _themeProvider,
                              height: size.height,
                              width: size.width,
                            ),
                          ),
                        ),
                    ],
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

class ServiceCardBackWidget extends StatelessWidget {
  const ServiceCardBackWidget(
      {Key? key,
      required ThemeProvider themeProvider,
      required this.height,
      required this.width,
      required this.serviceSectionModel})
      : _themeProvider = themeProvider,
        super(key: key);

  final ThemeProvider _themeProvider;
  final double height;
  final double width;
  final ServiceSectionModel serviceSectionModel;

  @override
  Widget build(BuildContext context) {
    final palette = AppPalette.of(_themeProvider.lightTheme);
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Expanded(
          child: Center(
            child: SingleChildScrollView(
              child: AdaptiveText(
                serviceSectionModel.description,
                textAlign: TextAlign.center,
                style: montserratStyle(
                  color: palette.secondary,
                  fontSize: 13.5,
                  fontWeight: FontWeight.w400,
                  height: 1.6,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 14.0),
        Divider(color: palette.border, height: 1),
        const SizedBox(height: 14.0),
        SizedBox(
          height: 40.0,
          child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: kPrimaryColor,
                foregroundColor: Colors.white,
                elevation: 0,
                padding: const EdgeInsets.symmetric(horizontal: 24),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              onPressed: () => showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  backgroundColor: palette.surface,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                    side: BorderSide(color: palette.border),
                  ),
                  title: AdaptiveText(
                    "Hire Me!",
                    style: montserratStyle(
                      fontSize: 24.0,
                      fontWeight: FontWeight.w700,
                      color: palette.foreground,
                    ),
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: Text(
                        "Close",
                        style: TextStyle(color: palette.secondary),
                      ),
                    ),
                  ],
                  content: Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CustomFilledBtn(
                        height: 44.0,
                        onPressed: () => launchURL(context, host.linkedInUrl),
                        btnColor: const Color(0xFF0E76A8),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            FaIcon(FontAwesomeIcons.linkedin, size: 18),
                            SizedBox(width: 8.0),
                            Text("LinkedIn"),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              child: Text(
                "HIRE ME",
                style: montserratStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                  fontSize: 13.0,
                  letterSpacing: 1.0,
                ),
              ),
            ),
          ),
      ],
    );
  }
}
