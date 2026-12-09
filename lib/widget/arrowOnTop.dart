import 'package:folio/constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:folio/provider/themeProvider.dart';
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
      bottom: 90,
      right: 0,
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
    final _themeProvider = Provider.of<ThemeProvider>(context);
    return Padding(
      padding: EdgeInsets.only(top: MediaQuery.of(context).size.height * 0.025),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          InkWell(
            onTap: widget.onPressed,
            onHover: (isHovering) {
              if (isHovering) {
                setState(() {
                  isHover = true;
                });
              } else {
                setState(() {
                  isHover = false;
                });
              }
            },
            child: Container(
              decoration: BoxDecoration(
                color: _themeProvider.lightTheme
                    ? Colors.grey[200]
                    : Colors.grey[900],
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(8.0),
                  bottomLeft: Radius.circular(8.0),
                ),
                boxShadow: isHover
                    ? [
                        BoxShadow(
                          color: _themeProvider.lightTheme
                              ? Colors.black12
                              : kPrimaryColor.withAlpha(200),
                          blurRadius: 12.0,
                          offset: Offset(2.0, 3.0),
                        ),
                      ]
                    : [],
              ),
              child: Icon(
                Icons.arrow_drop_up_outlined,
                color: kPrimaryColor,
                size: MediaQuery.of(context).size.height * 0.05,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
