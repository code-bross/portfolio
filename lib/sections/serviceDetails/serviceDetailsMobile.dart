import 'package:carousel_slider/carousel_controller.dart';
import 'package:carousel_slider/carousel_slider.dart' as carousel;
import 'package:flutter/material.dart';
import 'package:folio/constants.dart';
import 'package:folio/provider/themeProvider.dart';
import 'package:folio/provider/themeStyles.dart';
import 'package:folio/widget/adaptiveText.dart';
import 'package:provider/provider.dart';

class ServiceDetailsMobile extends StatefulWidget {
  final ProjectModel projectModel;

  const ServiceDetailsMobile({Key? key, required this.projectModel})
      : super(key: key);

  @override
  _ServiceDetailsMobileState createState() => _ServiceDetailsMobileState();
}

class _ServiceDetailsMobileState extends State<ServiceDetailsMobile> {
  final CarouselSliderController _carouselController =
      CarouselSliderController();
  final ValueNotifier<int> _currentIndex = ValueNotifier<int>(0);

  @override
  void dispose() {
    _currentIndex.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final _themeProvider = Provider.of<ThemeProvider>(context);
    final int cacheHeight =
        (100.0 * MediaQuery.of(context).devicePixelRatio).round().clamp(150, 400);
    return Scaffold(
      appBar: AppBar(
        title: AdaptiveText(widget.projectModel.title),
      ),
      backgroundColor: _themeProvider.lightTheme ? Colors.white : Colors.black,
      body: SelectionArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.only(
              top: 15.0,
              left: 10.0,
              right: 10.0,
              bottom: 10.0,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AdaptiveText(
                  "My Previous Work",
                  style: TextStyle(
                    color:
                        _themeProvider.lightTheme ? Colors.black : Colors.white,
                  ),
                ),
                const SizedBox(height: 10.0),
                AdaptiveText(
                  widget.projectModel.title,
                  style: montserratStyle(
                    fontSize: 28.0,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.2,
                    color:
                        _themeProvider.lightTheme ? Colors.black : Colors.white,
                  ),
                ),
                SelectionContainer.disabled(
                  child: RepaintBoundary(
                    child: carousel.CarouselSlider.builder(
                      itemCount: widget.projectModel.storeImages.length,
                      carouselController: _carouselController,
                      itemBuilder: (context, index, i) => Image.asset(
                        widget.projectModel.storeImages[index],
                        height: 100.0,
                        cacheHeight: cacheHeight,
                        filterQuality: FilterQuality.medium,
                        gaplessPlayback: true,
                      ),
                      options: carousel.CarouselOptions(
                        autoPlay: true,
                        autoPlayInterval: const Duration(seconds: 3),
                        enlargeCenterPage: true,
                        onPageChanged: (index, reason) {
                          _currentIndex.value = index;
                        },
                      ),
                    ),
                  ),
                ),
                ValueListenableBuilder<int>(
                  valueListenable: _currentIndex,
                  builder: (context, currentIndex, _) {
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(
                          widget.projectModel.storeImages.length, (index) {
                        return AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          width: currentIndex == index ? 25.0 : 7.0,
                          height: 7.0,
                          margin: const EdgeInsets.symmetric(
                              vertical: 10.0, horizontal: 2.0),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(360),
                            color: currentIndex == index
                                ? kPrimaryColor
                                : kPrimaryColor.withAlpha(100),
                          ),
                        );
                      }),
                    );
                  },
                ),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.play_arrow,
                      color: kPrimaryColor,
                    ),
                    AdaptiveText(
                      widget.projectModel.title,
                      style: montserratStyle(
                        fontSize: 28.0,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.2,
                        color: _themeProvider.lightTheme
                            ? Colors.black
                            : Colors.white,
                      ),
                    ),
                  ],
                ),
                AdaptiveText(
                  widget.projectModel.description,
                  style: montserratStyle(
                    height: 2.0,
                    color:
                        _themeProvider.lightTheme ? Colors.black : Colors.white,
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
