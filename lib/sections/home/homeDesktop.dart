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

class HomeDesktop extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final _themeProvider = Provider.of<ThemeProvider>(context);
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;

    return Container(
      height: height - 50,
      width: width,
      child: Stack(
        children: [
          Positioned(
            top: width < 1200 ? height * 0.15 : height * 0.1,
            right: width * 0.01,
            child: EntranceFader(
              offset: Offset.zero,
              delay: const Duration(milliseconds: 120),
              duration: const Duration(milliseconds: 350),
              child: Image.asset(
                'assets/sakun_2.png',
                height: width < 1200 ? height * 0.8 : height * 0.85,
                opacity: const AlwaysStoppedAnimation(0.9),
                gaplessPlayback: true,
              ),
            ),
          ),
          Container(
            margin: EdgeInsets.fromLTRB(width * 0.1, height * 0.2, width * 0.1, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      AdaptiveText(
                        "WELCOME TO MY PORTFOLIO! ",
                        style: montserratStyle(
                          fontSize: height * 0.03,
                          fontWeight: FontWeight.w300,
                          color: _themeProvider.lightTheme
                              ? Colors.black
                              : Colors.white,
                        ),
                      ),
                      EntranceFader(
                        offset: Offset.zero,
                        delay: const Duration(milliseconds: 180),
                        duration: const Duration(milliseconds: 350),
                        child: Image.asset(
                          "assets/hi.webp",
                          height: height * 0.05,
                          gaplessPlayback: true,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: height * 0.04,
                  ),
                  AdaptiveText(
                    host.nickName,
                    style: montserratStyle(
                        fontSize: width < 1200 ? height * 0.085 : height * 0.095,
                        fontWeight: FontWeight.w100,
                        color: _themeProvider.lightTheme
                            ? Colors.black
                            : Colors.white,
                        letterSpacing: 4.0),
                  ),
                  AdaptiveText(
                    host.name,
                    style: montserratStyle(
                        color: _themeProvider.lightTheme
                            ? Colors.black
                            : Colors.white,
                        fontSize: width < 1200 ? height * 0.085 : height * 0.095,
                        fontWeight: FontWeight.w500,
                        letterSpacing: 5.0),
                  ),
                  EntranceFader(
                    offset: const Offset(-10, 0),
                    delay: const Duration(milliseconds: 120),
                    duration: const Duration(milliseconds: 350),
                    child: SelectionContainer.disabled(
                      child: RepaintBoundary(
                        child: Row(
                          children: [
                            Icon(
                              Icons.play_arrow_rounded,
                              color: kPrimaryColor,
                            ),
                            AnimatedTextKit(
                                isRepeatingAnimation: false,
                                pause: const Duration(milliseconds: 200),
                                animatedTexts: host.positions
                                    .map((e) => TypewriterAnimatedText(
                                          e,
                                          textStyle: montserratStyle(
                                            fontSize: height * 0.03,
                                            fontWeight: FontWeight.w200,
                                            color: _themeProvider.lightTheme
                                                ? Colors.black
                                                : Colors.white,
                                          ),
                                        ))
                                    .toList())
                          ],
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: height * 0.05,
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: List.generate(
                      kSocialIcons.length,
                      (index) => WidgetAnimator(
                        child: SocialMediaIconBtn(
                          icon: kSocialIcons[index],
                          socialLink: kSocialLinks[index],
                          height: height * 0.035,
                          horizontalPadding: width * 0.005,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
