import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/material.dart';
import 'package:folio/animations/bottomAnimation.dart';
import 'package:folio/animations/entranceFader.dart';
import 'package:folio/constants.dart';
import 'package:folio/provider/themeProvider.dart';
import 'package:folio/provider/themeStyles.dart';
import 'package:folio/widget/adaptiveText.dart';
import 'package:folio/widget/socialMediaIcon.dart';
import 'package:provider/provider.dart';
import 'package:universal_html/html.dart' as html;

class HomeDesktop extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final lightTheme = Provider.of<ThemeProvider>(context).lightTheme;
    final palette = AppPalette.of(lightTheme);
    final size = MediaQuery.of(context).size;
    final heroMinHeight = (size.height - 68).clamp(620.0, 820.0);

    return Container(
      width: double.infinity,
      constraints: BoxConstraints(minHeight: heroMinHeight),
      decoration: BoxDecoration(
        color: palette.background,
        gradient: RadialGradient(
          center: const Alignment(0.65, -0.2),
          radius: 0.9,
          colors: [
            palette.accent.withAlpha(lightTheme ? 16 : 32),
            palette.background,
          ],
        ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 64),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                flex: 6,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: palette.surface,
                        borderRadius: BorderRadius.circular(999),
                        border: Border.all(color: palette.border),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Image.asset(
                            "assets/hi.webp",
                            height: 20,
                            gaplessPlayback: true,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            "WELCOME TO MY PORTFOLIO",
                            style: montserratStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 1.4,
                              color: palette.secondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 28),
                    AdaptiveText(
                      host.nickName,
                      style: montserratStyle(
                        fontSize: size.width < 1200 ? 22 : 26,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0.4,
                        color: palette.accent,
                      ),
                    ),
                    const SizedBox(height: 8),
                    AdaptiveText(
                      host.name,
                      style: montserratStyle(
                        color: palette.foreground,
                        fontSize: size.width < 1200 ? 52 : 68,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -1.8,
                        height: 1.08,
                      ),
                    ),
                    const SizedBox(height: 18),
                    EntranceFader(
                      offset: const Offset(-10, 0),
                      delay: const Duration(milliseconds: 120),
                      duration: const Duration(milliseconds: 350),
                      child: SelectionContainer.disabled(
                        child: RepaintBoundary(
                          child: Row(
                            children: [
                              Container(
                                width: 10,
                                height: 10,
                                decoration: BoxDecoration(
                                  color: palette.accent,
                                  shape: BoxShape.circle,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: AnimatedTextKit(
                                  isRepeatingAnimation: false,
                                  pause: const Duration(milliseconds: 200),
                                  animatedTexts: host.positions
                                      .map(
                                        (e) => TypewriterAnimatedText(
                                          e,
                                          textStyle: montserratStyle(
                                            fontSize: 22,
                                            fontWeight: FontWeight.w500,
                                            color: palette.secondary,
                                          ),
                                        ),
                                      )
                                      .toList(),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 540),
                      child: AdaptiveText(
                        host.aboutMeTitle,
                        style: montserratStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w400,
                          color: palette.secondary,
                          height: 1.7,
                        ),
                      ),
                    ),
                    const SizedBox(height: 32),
                    Wrap(
                      spacing: 14,
                      runSpacing: 12,
                      children: [
                        ElevatedButton.icon(
                          onPressed: () {
                            html.window.open(host.resumePath, "pdf");
                          },
                          icon: const Icon(Icons.description_outlined, size: 18),
                          label: const Text("이력서 보기"),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: kPrimaryColor,
                            foregroundColor: Colors.white,
                            elevation: 0,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 24,
                              vertical: 18,
                            ),
                            textStyle: montserratStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                        OutlinedButton.icon(
                          onPressed: () => launchURL(context, host.githubUrl),
                          icon: const Icon(Icons.open_in_new, size: 18),
                          label: const Text("GitHub"),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: palette.foreground,
                            side: BorderSide(color: palette.border),
                            backgroundColor: palette.surface,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 24,
                              vertical: 18,
                            ),
                            textStyle: montserratStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 36),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: List.generate(
                        kSocialIcons.length,
                        (index) => WidgetAnimator(
                          child: SocialMediaIconBtn(
                            icon: kSocialIcons[index],
                            socialLink: kSocialLinks[index],
                            height: 19,
                            horizontalPadding: 5,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 48),
              Expanded(
                flex: 4,
                child: EntranceFader(
                  offset: const Offset(0, 12),
                  delay: const Duration(milliseconds: 120),
                  duration: const Duration(milliseconds: 350),
                  child: RepaintBoundary(
                    child: Container(
                      height: size.width < 1200 ? 440 : 520,
                      decoration: BoxDecoration(
                        color: palette.surface,
                        borderRadius: BorderRadius.circular(28),
                        border: Border.all(color: palette.border),
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            palette.surface,
                            palette.surfaceSubtle,
                          ],
                        ),
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          DecoratedBox(
                            decoration: BoxDecoration(
                              gradient: RadialGradient(
                                center: const Alignment(0, -0.15),
                                radius: 0.85,
                                colors: [
                                  palette.accent.withAlpha(lightTheme ? 24 : 44),
                                  Colors.transparent,
                                ],
                              ),
                            ),
                          ),
                          Align(
                            alignment: Alignment.bottomCenter,
                            child: Image.asset(
                              'assets/sakun_2.png',
                              fit: BoxFit.contain,
                              height: size.width < 1200 ? 410 : 490,
                              gaplessPlayback: true,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
