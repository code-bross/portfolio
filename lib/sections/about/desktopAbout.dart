import 'package:flutter/material.dart';
import 'package:folio/constants.dart';
import 'package:folio/provider/themeProvider.dart';
import 'package:folio/provider/themeStyles.dart';
import 'package:folio/widget/aboutMeMetaData.dart';
import 'package:folio/widget/adaptiveText.dart';
import 'package:folio/widget/communityIconBtn.dart';
import 'package:folio/widget/customBtn.dart';
import 'package:folio/widget/customTextHeading.dart';
import 'package:folio/widget/toolsTechWidget.dart';
import 'package:provider/provider.dart';
import 'package:universal_html/html.dart' as html;

class AboutDesktop extends StatelessWidget {
  final _communityLogoHeight = [44.0, 50.0, 26.0];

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
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SectionHeader(
                eyebrow: "ABOUT ME",
                title: "개발자 소개",
                subtitle: "안정적인 아키텍처와 매끄러운 사용자 경험을 고민합니다.",
              ),
              const SizedBox(height: 36),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    flex: 4,
                    child: Column(
                      children: [
                        Container(
                          height: 400,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: palette.surface,
                            borderRadius: BorderRadius.circular(24),
                            border: Border.all(color: palette.border),
                          ),
                          clipBehavior: Clip.antiAlias,
                          child: Align(
                            alignment: Alignment.bottomCenter,
                            child: Image.asset(
                              'assets/sakun_2.png',
                              height: 370,
                              fit: BoxFit.contain,
                              gaplessPlayback: true,
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: palette.surface,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: palette.border),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              AboutMeMetaData(
                                data: "Name",
                                information: host.name,
                              ),
                              const SizedBox(height: 14),
                              Divider(color: palette.border, height: 1),
                              const SizedBox(height: 14),
                              AboutMeMetaData(
                                data: "Email",
                                information: host.email,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 28),
                  Expanded(
                    flex: 7,
                    child: Container(
                      padding: const EdgeInsets.all(32),
                      decoration: BoxDecoration(
                        color: palette.surface,
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(color: palette.border),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "WHO AM I",
                            style: montserratStyle(
                              color: palette.accent,
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 1.8,
                            ),
                          ),
                          const SizedBox(height: 14),
                          AdaptiveText(
                            host.aboutMeTitle,
                            style: montserratStyle(
                              fontSize: 26,
                              fontWeight: FontWeight.w700,
                              height: 1.35,
                              letterSpacing: -0.4,
                              color: palette.foreground,
                            ),
                          ),
                          const SizedBox(height: 18),
                          AdaptiveText(
                            host.aboutMeDescription,
                            style: montserratStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w400,
                              color: palette.secondary,
                              height: 1.85,
                            ),
                          ),
                          const SizedBox(height: 28),
                          Divider(color: palette.border, height: 1),
                          const SizedBox(height: 24),
                          Text(
                            "TECHNOLOGIES",
                            style: montserratStyle(
                              color: palette.accent,
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 1.8,
                            ),
                          ),
                          const SizedBox(height: 16),
                          Wrap(
                            spacing: 10,
                            runSpacing: 10,
                            children: [
                              for (final tool in kTools)
                                ToolTechWidget(techName: tool),
                            ],
                          ),
                          const SizedBox(height: 28),
                          Divider(color: palette.border, height: 1),
                          const SizedBox(height: 24),
                          Wrap(
                            spacing: 16,
                            runSpacing: 12,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            children: [
                              OutlinedCustomBtn(
                                onPressed: () {
                                  html.window.open(host.resumeUrl, "pdf");
                                },
                                btnText: "Resume",
                              ),
                              for (int i = 0; i < kCommunityLogo.length; i++)
                                CommunityIconBtn(
                                  icon: kCommunityLogo[i],
                                  link: kCommunityLinks[i],
                                  height: _communityLogoHeight[i],
                                ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
