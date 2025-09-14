import 'package:flutter/material.dart';
import 'project_veiw.dart';

class Visual extends StatelessWidget {
  const Visual({
    required this.lightColor,
    required this.darkColor,
    required this.isVisble,
    required this.projectImage,
    super.key,
  });
  final bool isVisble;

  final List<String> projectImage;
  final Color lightColor;
  final Color darkColor;
  @override
  Widget build(BuildContext context) => Container(
        clipBehavior: Clip.hardEdge,
        decoration: ShapeDecoration(
          color: Theme.of(context).brightness == Brightness.dark ? darkColor : null,
          gradient: Theme.of(context).brightness == Brightness.dark
              ? null
              : RadialGradient(
                  colors: [
                    lightColor.withAlpha(155), // Mid color
                    lightColor.withAlpha(175), // Mid color
                    lightColor.withAlpha(200), // Mid color
                    lightColor.withAlpha(235),
                    lightColor, // Outer color
                  ],
                  stops: const [0.2, 0.4, 0.6, 0.8, 1.0], // Control the gradient spread
                ),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(56)),
        ),
        // The TwoDimensionalGridView is now the child of the Container.
        child: Projectveiw(
          isVisble: isVisble,
          projectImage: projectImage,
          color: Theme.of(context).brightness == Brightness.dark ? lightColor : darkColor,
        ),
      );
}
