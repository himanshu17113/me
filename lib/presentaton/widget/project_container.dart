import 'package:flutter/material.dart';
import '../../const.dart';
import '../../util/extensions/extensions.dart';
import 'visual.dart';

class ProjectContainer extends StatelessWidget {
  const ProjectContainer(
      {required this.lightColor,
      required this.darkColor,
      required this.projectImage,
      required this.projectDetails,
      super.key,
      this.isVisble = false,
      this.isReversed = false});
  final bool isVisble;
  final Color lightColor;
  final Color darkColor;
  final bool isReversed;
  final List<String> projectImage;
  final String projectDetails;

  @override
  Widget build(BuildContext context) {
    final visual = Expanded(
        flex: 6,
        child: Visual(
          isVisble: isVisble,
          lightColor: lightColor,
          darkColor: darkColor,
          projectImage: projectImage,
        ));
    final aboutProject = Expanded(
      flex: 4,
      child: Container(
        margin: EdgeInsets.all(screenWidth * .02),
        decoration: ShapeDecoration(
            // color: Theme.of(context).colorScheme.surfaceContainerLow,
            shape: RoundedSuperellipseBorder(borderRadius: BorderRadiusGeometry.circular(56))),
        child: const Text("jhgfskdlghghsgdhjgjhghjdfghjghjfgshdghjsfghfsghdsghjdgfghgdgfhgsdfghfgfghjdghjdghgdfjh"),
      ),
    );
    final widgets = isReversed
        ? [
            aboutProject,
            visual,
          ]
        : [
            visual,
            aboutProject,
          ];
    return AnimatedContainer(
      duration: Durations.extralong4,
      height: 470,
      curve: Curves.easeInOut,
      width: !isVisble ? 0 : screenWidth,
      alignment: Alignment.center,
      margin: EdgeInsets.fromLTRB(
          screenHeight * (context.isMobile ? .02 : .05), screenHeight * 0.05, context.isMobile ? 50 : screenWidth * 0.05, screenHeight * 0.02),
      padding: EdgeInsets.all(!isVisble ? 0 : screenWidth * .012),
      decoration: ShapeDecoration(
        shape: RoundedSuperellipseBorder(borderRadius: BorderRadiusGeometry.circular(!isVisble ? 0 : 56)),
        color: Theme.of(context).colorScheme.surfaceContainerLow,
      ),
      child: DecoratedBox(
        decoration: ShapeDecoration(shadows: [
          BoxShadow(
            color: Theme.of(context).shadowColor.withAlpha(40),
            spreadRadius: 2,
            blurRadius: 18,
            offset: const Offset(5, 5),
          ),
        ], color: Theme.of(context).colorScheme.surfaceContainerLow, shape: RoundedSuperellipseBorder(borderRadius: BorderRadiusGeometry.circular(56))),
        child: !context.isMobile
            ? Row(children: widgets)
            : Column(
                children: widgets,
              ),
      ),
    );
  }
}
