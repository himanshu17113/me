import 'dart:math';

import 'package:flutter/material.dart';

class AnimateTheme extends StatefulWidget {
  const AnimateTheme({
    required this.child,
    required this.light,
    super.key,
  });

  final Widget child;
  final bool light;

  @override
  State<AnimateTheme> createState() => _AnimateThemeState();
}

class _AnimateThemeState extends State<AnimateTheme> with SingleTickerProviderStateMixin {
  Widget? _previousChild;
  late final AnimationController _animationController;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800), // Standardized duration
    );

    // The status listener now simply rebuilds the widget tree when the animation is done.
    // This allows the build method to return the final widget state without the animation stack.
    _animationController.addStatusListener((status) {
      if (status == AnimationStatus.completed || status == AnimationStatus.dismissed) {
        setState(() {});
      }
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    // The animation's upper bound is now correctly calculated here,
    // where we have access to MediaQuery.
    final MediaQueryData mediaQuery = MediaQuery.of(context);
    final double diagonal = sqrt(pow(mediaQuery.size.width, 2) + pow(mediaQuery.size.height, 2));

    _animation = Tween<double>(begin: 0, end: diagonal).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );

    // On the very first build, we set the previous child to avoid a null state.
    _previousChild ??= widget.child;
  }

  @override
  void didUpdateWidget(covariant AnimateTheme oldWidget) {
    super.didUpdateWidget(oldWidget);

    // If the theme preference changes, we store the old widget and trigger the animation.
    if (oldWidget.light != widget.light) {
      _previousChild = oldWidget.child;

      if (widget.light) {
        // Animating to light theme
        _animationController.forward(from: 0);
      } else {
        // Animating to dark theme
        _animationController.reverse(from: 1);
      }
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // If the animation is not running, we simply show the current child.
    if (!_animationController.isAnimating || _previousChild == null) {
      return widget.child;
    }

    // While animating, we build a stack that holds both the old and new themes.
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, _) {
        // The widget that will be revealed or hidden by the circular clip.
        final Widget childToClip = widget.light ? widget.child : _previousChild!;
        // The widget that will be at the bottom of the stack.
        final Widget bottomChild = widget.light ? _previousChild! : widget.child;

        return Stack(
          textDirection: TextDirection.ltr,
          fit: StackFit.expand,
          children: [
            bottomChild,
            ClipPath(
              clipper: CircularClipper(
                _animation.value,
                // The animation originates from the top-right corner.
                MediaQuery.of(context).size.topRight(Offset.zero),
              ),
              child: childToClip,
            ),
          ],
        );
      },
    );
  }
}

class CircularClipper extends CustomClipper<Path> {
  const CircularClipper(this.radius, this.center);
  final double radius;
  final Offset center;

  @override
  Path getClip(Size size) {
    // This creates a circular path that will be used to clip the widget.
    return Path()..addOval(Rect.fromCircle(radius: radius, center: center));
  }

  @override
  bool shouldReclip(covariant CircularClipper oldClipper) {
    // Only reclip if the radius or center has changed for better performance.
    return oldClipper.radius != radius || oldClipper.center != center;
  }
}
