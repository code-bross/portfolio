import 'package:flutter/material.dart';
import 'package:folio/animations/bottomAnimation.dart';
import 'package:folio/constants.dart';
import 'package:folio/provider/themeProvider.dart';
import 'package:folio/provider/themeStyles.dart';
import 'package:folio/widget/customTextHeading.dart';
import 'package:provider/provider.dart';

class ContactDesktop extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final lightTheme = Provider.of<ThemeProvider>(context).lightTheme;
    final palette = AppPalette.of(lightTheme);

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
              final columns = width >= 840 ? 3 : 1;
              const gap = 24.0;
              final cardWidth = (width - gap * (columns - 1)) / columns;

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SectionHeader(
                    eyebrow: "GET IN TOUCH",
                    title: "Contacts",
                    subtitle: "협업이나 기술 교류, 채용 관련 문의는 언제든 편하게 연락해 주세요.",
                  ),
                  const SizedBox(height: 36),
                  Wrap(
                    spacing: gap,
                    runSpacing: gap,
                    children: List.generate(
                      kContactIcons.length,
                      (index) => WidgetAnimator(
                        child: _ContactInfoCard(
                          width: cardWidth,
                          icon: kContactIcons[index],
                          title: kContactTitles[index],
                          detail: kContactDetails[index],
                          onTap: index == 2
                              ? () => launchURL(context, 'mailto:${host.email}')
                              : null,
                        ),
                      ),
                    ),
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

class _ContactInfoCard extends StatefulWidget {
  final double width;
  final IconData icon;
  final String title;
  final String detail;
  final VoidCallback? onTap;

  const _ContactInfoCard({
    required this.width,
    required this.icon,
    required this.title,
    required this.detail,
    this.onTap,
  });

  @override
  State<_ContactInfoCard> createState() => _ContactInfoCardState();
}

class _ContactInfoCardState extends State<_ContactInfoCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final lightTheme = Provider.of<ThemeProvider>(context).lightTheme;
    final palette = AppPalette.of(lightTheme);

    return SizedBox(
      width: widget.width,
      child: Material(
        color: palette.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(
            color: _hovered ? palette.accent : palette.border,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: widget.onTap,
          onHover: (value) {
            if (_hovered != value) setState(() => _hovered = value);
          },
          child: Padding(
            padding: const EdgeInsets.all(28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: palette.accentSoft,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(
                    widget.icon,
                    color: palette.accent,
                    size: 22,
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  widget.title.toUpperCase(),
                  style: montserratStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.5,
                    color: palette.muted,
                  ),
                ),
                const SizedBox(height: 8),
                SelectableText(
                  widget.detail,
                  style: montserratStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: palette.foreground,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
