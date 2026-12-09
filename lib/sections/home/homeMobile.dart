import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/material.dart';
import 'package:folio/constants.dart';
import 'package:folio/provider/themeProvider.dart';
import 'package:folio/provider/themeStyles.dart';
import 'package:folio/widget/socialMediaIcon.dart';
import 'package:provider/provider.dart';

class HomeMobile extends StatefulWidget {
  @override
  _HomeMobileState createState() => _HomeMobileState();
}

class _HomeMobileState extends State<HomeMobile> {
  @override
  Widget build(BuildContext context) {
    final _themeProvider = Provider.of<ThemeProvider>(context);
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;

    return Container(
      height: height,
      width: width,
      child: Stack(
        children: [
          Positioned(
            bottom: 0.0,
            right: -width * 0.25,
            child: Image.asset(
              'assets/sakun_2.png',
              height: height * 0.65,
              opacity: const AlwaysStoppedAnimation(0.9),
              gaplessPlayback: true,
            ),
          ),
          Container(
            margin: EdgeInsets.fromLTRB(
              width * 0.07,
              MediaQuery.of(context).padding.top +
                  kToolbarHeight +
                  height * 0.035,
              0,
              0,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      "HEY THERE! ",
                      style: montserratStyle(
                          fontSize: height * 0.025,
                          color: _themeProvider.lightTheme
                              ? Colors.black
                              : Colors.white,
                          fontWeight: FontWeight.w200),
                    ),
                    Image.asset(
                      "assets/hi.webp",
                      height: height * 0.03,
                      gaplessPlayback: true,
                    ),
                  ],
                ),
                SizedBox(
                  height: height * 0.01,
                ),
                Text(
                  "Z3r0ad",
                  style: montserratStyle(
                      fontSize: height * 0.055,
                      color: _themeProvider.lightTheme
                          ? Colors.black
                          : Colors.white,
                      fontWeight: FontWeight.w100,
                      letterSpacing: 1.1),
                ),
                Text(
                  "강영길",
                  style: montserratStyle(
                      color: _themeProvider.lightTheme
                          ? Colors.black
                          : Colors.white,
                      fontSize: height * 0.055,
                      fontWeight: FontWeight.w500),
                ),
                SelectionContainer.disabled(
                  child: RepaintBoundary(
                    child: Row(
                      children: [
                        Icon(
                          Icons.play_arrow_rounded,
                          color: kPrimaryColor,
                        ),
                        Expanded(
                          child: AnimatedTextKit(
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
                                  .toList()),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(
                  height: height * 0.035,
                ),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    for (int i = 0; i < kSocialIcons.length; i++)
                      SocialMediaIconBtn(
                        icon: kSocialIcons[i],
                        socialLink: kSocialLinks[i],
                        height: height * 0.03,
                        horizontalPadding: 2.0,
                      )
                  ],
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
