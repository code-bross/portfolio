import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:folio/provider/themeProvider.dart';
import 'package:folio/provider/themeStyles.dart';
import 'package:provider/provider.dart';

class ScrollToTop extends StatefulWidget {
  final ScrollController scrollController;
  final VoidCallback onPressed;

  const ScrollToTop({
    Key? key,
    required this.scrollController,
    required this.onPressed,
  }) : super(key: key);

  @override
  State<ScrollToTop> createState() => _ScrollToTopState();
}

class _ScrollToTopState extends State<ScrollToTop> {
  bool _visible = false;

  @override
  void initState() {
    super.initState();
    widget.scrollController.addListener(_onScroll);
  }

  @override
  void didUpdateWidget(ScrollToTop oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.scrollController != widget.scrollController) {
      oldWidget.scrollController.removeListener(_onScroll);
      widget.scrollController.addListener(_onScroll);
      _visible = false;
    }
  }

  void _onScroll() {
    if (!widget.scrollController.hasClients) return;
    final position = widget.scrollController.position;
    final visible =
        position.pixels > kToolbarHeight &&
        position.userScrollDirection == ScrollDirection.reverse;
    if (visible != _visible) {
      setState(() => _visible = visible);
    }
  }

  @override
  void dispose() {
    widget.scrollController.removeListener(_onScroll);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: 28,
      right: 28,
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 200),
        child: _visible
            ? ArrowOnTop(onPressed: widget.onPressed)
            : const SizedBox.shrink(),
      ),
    );
  }
}

class ArrowOnTop extends StatefulWidget {
  final VoidCallback onPressed;

  const ArrowOnTop({Key? key, required this.onPressed}) : super(key: key);

  @override
  _ArrowOnTopState createState() => _ArrowOnTopState();
}

class _ArrowOnTopState extends State<ArrowOnTop> {
  bool isHover = false;

  @override
  Widget build(BuildContext context) {
    final lightTheme = Provider.of<ThemeProvider>(context).lightTheme;
    final palette = AppPalette.of(lightTheme);

    return Material(
      color: isHover ? palette.accent : palette.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(
          color: isHover ? palette.accent : palette.border,
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: widget.onPressed,
        onHover: (isHovering) {
          if (isHover != isHovering) {
            setState(() => isHover = isHovering);
          }
        },
        child: SizedBox(
          width: 46,
          height: 46,
          child: Icon(
            Icons.keyboard_arrow_up_rounded,
            color: isHover ? Colors.white : palette.foreground,
            size: 26,
          ),
        ),
      ),
    );
  }
}
