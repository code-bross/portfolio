import 'dart:async';
import 'package:flutter/material.dart';

class Animator extends StatefulWidget {
  final Widget child;
  final Duration time;

  const Animator({Key? key, required this.child, required this.time})
      : super(key: key);

  @override
  _AnimatorState createState() => _AnimatorState();
}

class _AnimatorState extends State<Animator>
    with SingleTickerProviderStateMixin {
  Timer? _timer;
  late final AnimationController _animationController;
  late final Animation<double> _animation;
  bool _completed = false;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 350),
      vsync: this,
    );
    _animationController.addStatusListener(_onStatusChanged);
    _animation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOutCubic,
    );
    if (widget.time == Duration.zero) {
      _animationController.forward();
    } else {
      _timer = Timer(widget.time, () {
        if (mounted) {
          _animationController.forward();
        }
      });
    }
  }

  void _onStatusChanged(AnimationStatus status) {
    if (status == AnimationStatus.completed && !_completed && mounted) {
      setState(() => _completed = true);
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _animationController.removeStatusListener(_onStatusChanged);
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_completed) return widget.child;
    return FadeTransition(
      opacity: _animation,
      child: AnimatedBuilder(
        animation: _animation,
        child: widget.child,
        builder: (BuildContext context, Widget? child) {
          final dy = (1.0 - _animation.value) * -24.0;
          if (dy == 0.0) return child!;
          return Transform.translate(
            offset: Offset(0.0, dy),
            child: child,
          );
        },
      ),
    );
  }
}

Timer? _globalTimer;
Duration _globalDuration = Duration.zero;
const Duration _maxStaggerDelay = Duration(milliseconds: 240);

Duration wait() {
  _globalTimer?.cancel();
  _globalTimer = Timer(const Duration(milliseconds: 50), () {
    _globalDuration = Duration.zero;
  });
  final delay = _globalDuration;
  if (_globalDuration < _maxStaggerDelay) {
    _globalDuration += const Duration(milliseconds: 50);
  }
  return delay;
}

class WidgetAnimator extends StatelessWidget {
  final Widget child;

  const WidgetAnimator({Key? key, required this.child}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Animator(
      child: child,
      time: wait(),
    );
  }
}
