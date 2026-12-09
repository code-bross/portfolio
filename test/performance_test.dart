import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:folio/constants.dart';
import 'package:folio/provider/themeProvider.dart';
import 'package:folio/sections/mainSection.dart';
import 'package:folio/widget/arrowOnTop.dart';
import 'package:folio/widget/socialMediaIcon.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  testWidgets('Scroll direction changes do not rebuild page sections', (
    tester,
  ) async {
    final controller = ScrollController();
    addTearDown(controller.dispose);
    var sectionBuilds = 0;
    var backToTopPressed = false;

    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => ThemeProvider(),
        child: MaterialApp(
          home: Scaffold(
            body: Stack(
              children: [
                SectionsBody(
                  scrollController: controller,
                  sectionsLength: 3,
                  sectionWidget: (index) {
                    sectionBuilds++;
                    return SizedBox(
                      height: 1000,
                      child: Text('Section $index'),
                    );
                  },
                ),
                ScrollToTop(
                  scrollController: controller,
                  onPressed: () => backToTopPressed = true,
                ),
              ],
            ),
          ),
        ),
      ),
    );

    expect(sectionBuilds, 3);
    expect(find.byType(ArrowOnTop), findsNothing);
    await tester.drag(find.byType(ListView), const Offset(0, -250));
    await tester.pumpAndSettle();
    expect(sectionBuilds, 3);
    expect(find.byType(ArrowOnTop), findsOneWidget);

    await tester.tap(find.byType(ArrowOnTop));
    expect(backToTopPressed, isTrue);
    await tester.drag(find.byType(ListView), const Offset(0, 100));
    await tester.pumpAndSettle();
    expect(find.byType(ArrowOnTop), findsNothing);
    expect(sectionBuilds, 3);
    expect(
      find.ancestor(
        of: find.text('Section 0'),
        matching: find.byType(RepaintBoundary),
      ),
      findsWidgets,
    );
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
  });

  test('Project previews fit the transfer and decode budgets', () async {
    var totalBytes = 0;
    for (final project in projects) {
      final data = await rootBundle.load(project.backgroundImage);
      totalBytes += data.lengthInBytes;
      expect(data.lengthInBytes, lessThan(70 * 1024));
      final codec = await ui.instantiateImageCodec(data.buffer.asUint8List());
      final frame = await codec.getNextFrame();
      expect(frame.image.width, lessThanOrEqualTo(1024));
      expect(frame.image.height, lessThanOrEqualTo(1024));
      expect(codec.frameCount, 1);
      frame.image.dispose();
      codec.dispose();
    }
    expect(totalBytes, lessThan(200 * 1024));
  });

  test('The greeting image has no ongoing animation', () async {
    final data = await rootBundle.load('assets/hi.webp');
    final codec = await ui.instantiateImageCodec(data.buffer.asUint8List());
    expect(codec.frameCount, 1);
    expect(data.lengthInBytes, lessThan(10 * 1024));
    codec.dispose();
  });

  testWidgets('Social icons use bundled glyphs, not network images', (
    tester,
  ) async {
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => ThemeProvider(),
        child: MaterialApp(
          home: Scaffold(
            body: Row(
              children: [
                for (var index = 0; index < kSocialIcons.length; index++)
                  SocialMediaIconBtn(
                    icon: kSocialIcons[index],
                    socialLink: kSocialLinks[index],
                    height: 24,
                    horizontalPadding: 8,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
    expect(find.byType(FaIcon), findsNWidgets(kSocialIcons.length));
    expect(find.byType(Image), findsNothing);
    expect(tester.takeException(), isNull);
  });
}
