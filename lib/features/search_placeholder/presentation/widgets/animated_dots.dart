import 'dart:async';

import 'package:flutter/material.dart';

class AnimatedDots extends StatefulWidget {
  const AnimatedDots({
    super.key,
    this.interval = const Duration(milliseconds: 500),
    this.style,
  });

  final Duration interval;
  final TextStyle? style;

  @override
  State<AnimatedDots> createState() => _AnimatedDotsState();
}

class _AnimatedDotsState extends State<AnimatedDots> {
  static const _dotCounts = [1, 2, 3];

  Timer? _timer;
  int _dotCount = 1;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(widget.interval, (_) {
      if (!mounted) return;
      setState(() {
        final index = _dotCounts.indexOf(_dotCount);
        _dotCount = _dotCounts[(index + 1) % _dotCounts.length];
      });
    });
  }

  @override
  void didUpdateWidget(covariant AnimatedDots oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.interval != widget.interval) {
      _timer?.cancel();
      _timer = Timer.periodic(widget.interval, (_) {
        if (!mounted) return;
        setState(() {
          final index = _dotCounts.indexOf(_dotCount);
          _dotCount = _dotCounts[(index + 1) % _dotCounts.length];
        });
      });
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final dots = '.' * _dotCount;

    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 200),
      switchInCurve: Curves.easeInOut,
      switchOutCurve: Curves.easeInOut,
      child: Text(
        dots,
        key: ValueKey<int>(_dotCount),
        style: widget.style,
      ),
    );
  }
}
