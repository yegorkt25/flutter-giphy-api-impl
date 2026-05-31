import 'package:flutter/material.dart';

import 'animated_dots.dart';

class SearchPlaceholder extends StatefulWidget {
  const SearchPlaceholder({
    super.key,
    this.message = 'Type in query to search GIFs',
  });

  final String message;

  @override
  State<SearchPlaceholder> createState() => _SearchPlaceholderState();
}

class _SearchPlaceholderState extends State<SearchPlaceholder>
    with TickerProviderStateMixin {
  late final AnimationController _fadeController;
  late final AnimationController _scaleController;
  late final Animation<double> _fadeAnimation;
  late final Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _scaleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );

    _fadeAnimation = CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeIn,
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.06).animate(
      CurvedAnimation(parent: _scaleController, curve: Curves.easeInOut),
    );

    _fadeController.forward();
    _scaleController.repeat(reverse: true);
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _scaleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = theme.colorScheme.onSurfaceVariant;
    final textStyle = theme.textTheme.bodyLarge?.copyWith(color: color);

    return Center(
      child: FadeTransition(
        opacity: _fadeAnimation,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ScaleTransition(
              scale: _scaleAnimation,
              child: Icon(
                Icons.search_outlined,
                size: 56,
                color: color,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(widget.message, style: textStyle),
                SizedBox(
                  width: _dotsWidth(textStyle),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: AnimatedDots(style: textStyle),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  double _dotsWidth(TextStyle? style) {
    final painter = TextPainter(
      text: TextSpan(text: '...', style: style),
      textDirection: TextDirection.ltr,
    )..layout();
    return painter.width;
  }
}
