import 'package:folio/provider/themeProvider.dart';
import 'package:folio/provider/themeStyles.dart';
import 'package:provider/provider.dart';
import 'package:universal_html/html.dart' as html;
import 'package:flutter/material.dart';
import 'package:folio/animations/entranceFader.dart';
import 'package:folio/constants.dart';
import 'package:folio/sections/about/about.dart';
import 'package:folio/sections/contact/contact.dart';
import 'package:folio/sections/home/home.dart';
import 'package:folio/sections/navBar/navBarLogo.dart';
import 'package:folio/sections/portfolio/portfolio.dart';
import 'package:folio/sections/services/services.dart';
import 'package:folio/widget/arrowOnTop.dart';
import 'package:folio/widget/footer.dart';

class MainPage extends StatefulWidget {
  @override
  _MainPageState createState() => _MainPageState();
}


extension GlobalKeyExtension on GlobalKey {
  Rect? get globalPaintBounds {
    final renderObject = currentContext?.findRenderObject() as RenderBox?;
    if (renderObject == null) return null;

    final translation = renderObject.getTransformTo(null).getTranslation();

    final offset = Offset(translation.x, translation.y);
    return renderObject.paintBounds.shift(offset);
  }
}


class _MainPageState extends State<MainPage> {
  final ScrollController _scrollController = ScrollController();

  final List<String> _sectionsName = [
    "HOME",
    "ABOUT",
    "DEVELOPMENT",
    "PROJECTS",
    "CONTACT"
  ];

  final List<GlobalKey> _keys = [
    GlobalKey(),
    GlobalKey(),
    GlobalKey(),
    GlobalKey(),
    GlobalKey(),
  ];

  final List<IconData> _sectionsIcons = [
    Icons.home,
    Icons.person,
    Icons.computer,
    Icons.settings,
    Icons.build,
    Icons.article,
    Icons.phone,
  ];

  void _scroll(int i) {
    if (i < 0 || i >= _keys.length) return;
    final targetContext = _keys[i].currentContext;
    if (targetContext == null) return;
    final size = MediaQuery.of(context).size;
    final topInset = MediaQuery.of(context).padding.top + kToolbarHeight;
    final alignment = (topInset / size.height).clamp(0.0, 0.5).toDouble();

    Scrollable.ensureVisible(
      targetContext,
      alignment: alignment,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeOutCubic,
    );
  }

  Widget sectionWidget(int i) {
    switch (i) {
      case 0:
        return HomePage(_keys[0]);
      case 1:
        return About(_keys[1]);
      case 2:
        return Services(_keys[2]);
      case 3:
        return Portfolio(_keys[3]);
      case 4:
        return Contact(_keys[4]);
      case 5:
        return Footer();
      default:
        return Container();
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final _themeProv = Provider.of<ThemeProvider>(context);
    final palette = AppPalette.of(_themeProv.lightTheme);
    final isDesktop = MediaQuery.of(context).size.width >= 1100;
    return Scaffold(
      extendBodyBehindAppBar: false,
      backgroundColor: palette.background,
      appBar: !isDesktop
          ? AppBar(
              iconTheme: IconThemeData(color: palette.foreground),
              elevation: 0,
              scrolledUnderElevation: 0,
              backgroundColor: palette.background,
              bottom: PreferredSize(
                preferredSize: const Size.fromHeight(1),
                child: Container(height: 1, color: palette.border),
              ),
              title: const Align(
                alignment: Alignment.centerRight,
                child: NavBarLogo(height: 26),
              ),
              titleSpacing: 20,
            )
          : _appBarTabDesktop(context, _themeProv),
      drawer: !isDesktop ? _appBarMobile(_themeProv) : null,
      body: Stack(
        children: [
          SelectionArea(
            child: SectionsBody(
              scrollController: _scrollController,
              sectionsLength: _sectionsName.length + 1,
              sectionWidget: sectionWidget,
            ),
          ),
          ScrollToTop(
            scrollController: _scrollController,
            onPressed: () => _scroll(0),
          ),
        ],
      ),
    );
  }

  Widget _appBarActions(
      String childText, int index, IconData icon, ThemeProvider themeProvider) {
    final palette = AppPalette.of(themeProvider.lightTheme);
    return MediaQuery.of(context).size.width >= 1100
        ? TextButton(
            onPressed: () => _scroll(index),
            style: TextButton.styleFrom(
              foregroundColor: palette.secondary,
              overlayColor: palette.accentSoft,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: Text(
              childText,
              style: montserratStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.6,
                color: palette.foreground,
              ),
            ),
          )
        : Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 4.0),
            child: ListTile(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              hoverColor: palette.accentSoft,
              onTap: () {
                _scroll(index);
                Navigator.pop(context);
              },
              leading: Icon(
                icon,
                color: palette.accent,
                size: 20,
              ),
              title: Text(
                childText,
                style: montserratStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: palette.foreground,
                ),
              ),
            ),
          );
  }

  PreferredSizeWidget _appBarTabDesktop(
      BuildContext context, ThemeProvider themeProvider) {
    final palette = AppPalette.of(themeProvider.lightTheme);

    return PreferredSize(
      preferredSize: const Size.fromHeight(68),
      child: Container(
        height: 68,
        decoration: BoxDecoration(
          color: palette.background,
          border: Border(bottom: BorderSide(color: palette.border)),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 40),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1200),
            child: Row(
              children: [
                EntranceFader(
                  offset: const Offset(0, -8),
                  duration: const Duration(milliseconds: 200),
                  delay: const Duration(milliseconds: 50),
                  child: InkWell(
                    onTap: () => _scroll(0),
                    borderRadius: BorderRadius.circular(8),
                    child: const NavBarLogo(height: 26),
                  ),
                ),
                const Spacer(),
                for (int i = 0; i < _sectionsName.length; i++) ...[
                  _appBarActions(
                    _sectionsName[i],
                    i,
                    _sectionsIcons[i],
                    themeProvider,
                  ),
                  const SizedBox(width: 4),
                ],
                const SizedBox(width: 12),
                ElevatedButton.icon(
                  onPressed: () {
                    html.window.open(host.resumePath, "pdf");
                  },
                  icon: const Icon(Icons.description_outlined, size: 16),
                  label: Text(
                    "RESUME",
                    style: montserratStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1.0,
                      color: Colors.white,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: kPrimaryColor,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 14,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Tooltip(
                  message: themeProvider.lightTheme ? "Dark mode" : "Light mode",
                  child: Material(
                    color: palette.surface,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                      side: BorderSide(color: palette.border),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: InkWell(
                      onTap: () {
                        themeProvider.lightTheme = !themeProvider.lightTheme;
                      },
                      child: SizedBox(
                        width: 40,
                        height: 40,
                        child: Icon(
                          themeProvider.lightTheme
                              ? Icons.dark_mode_outlined
                              : Icons.light_mode_outlined,
                          size: 19,
                          color: palette.foreground,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _appBarMobile(ThemeProvider theme) {
    final palette = AppPalette.of(theme.lightTheme);
    return Drawer(
      child: Material(
        color: palette.surface,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(0, 25.0, 0, 0),
          child: ListView(
            children: [
              const Center(
                child: NavBarLogo(
                  height: 28,
                ),
              ),
              const SizedBox(height: 12),
              Divider(color: palette.border, height: 1),
              ListTile(
                leading: Icon(
                  theme.lightTheme
                      ? Icons.dark_mode_outlined
                      : Icons.light_mode_outlined,
                  color: palette.accent,
                ),
                title: Text(
                  "Dark Mode",
                  style: montserratStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: palette.foreground,
                  ),
                ),
                trailing: Switch(
                  inactiveTrackColor: palette.border,
                  value: !theme.lightTheme,
                  onChanged: (value) {
                    theme.lightTheme = !value;
                  },
                  activeColor: palette.accent,
                ),
              ),
              Divider(color: palette.border, height: 1),
              const SizedBox(height: 8),
              for (int i = 0; i < _sectionsName.length; i++)
                _appBarActions(_sectionsName[i], i, _sectionsIcons[i], theme),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: kPrimaryColor,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () {
                    launchURL(context, host.resumeUrl);
                  },
                  icon: const Icon(Icons.description_outlined, size: 18),
                  label: Text(
                    "RESUME",
                    style: montserratStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1.0,
                      color: Colors.white,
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

class SectionsBody extends StatelessWidget {
  final ScrollController scrollController;
  final int sectionsLength;
  final Widget Function(int) sectionWidget;

  const SectionsBody({
    Key? key,
    required this.scrollController,
    required this.sectionsLength,
    required this.sectionWidget,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListView(
      controller: scrollController,
      cacheExtent: 5000,
      children: List.generate(sectionsLength, sectionWidget),
    );
  }
}
