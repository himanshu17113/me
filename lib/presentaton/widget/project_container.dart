import 'dart:math';
import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import '../../const.dart';
import '../../util/extensions/extensions.dart';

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
  final String projectImage;
  final String projectDetails;

  @override
  Widget build(BuildContext context) {
    final projectImage = Expanded(
        flex: 5,
        child: Visual(
          lightColor: lightColor,
          darkColor: darkColor,
        ));
    final aboutProject = Expanded(
      flex: 3,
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
            projectImage,
          ]
        : [
            projectImage,
            aboutProject,
          ];
    return AnimatedContainer(
      duration: Durations.extralong4,
      height: 550,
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

const width = 160.0;
// A constant used to create a rounded superellipse border shape.
const double kSuperellipseRadius = 56.0;

/// The top-level widget that provides the visual decoration and holds the grid.
class Visual extends StatelessWidget {
  const Visual({
    required this.lightColor,
    required this.darkColor,
    super.key,
  });

  final Color lightColor;
  final Color darkColor;

  @override
  Widget build(BuildContext context) => Container(
        clipBehavior: Clip.hardEdge,
        decoration: ShapeDecoration(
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
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(kSuperellipseRadius)),
        ),
        // The TwoDimensionalGridView is now the child of the Container.
        child: TwoDimensionalGridView(
          cacheExtent: 1000,
          diagonalDragBehavior: DiagonalDragBehavior.free,
          padding: EdgeInsets.fromLTRB(20, 60, 20, 20),
          delegate: TwoDimensionalChildBuilderDelegate(
            maxXIndex: 3,
            maxYIndex: 0,
            builder: (BuildContext context, ChildVicinity vicinity) {
              return Container(
                margin: vicinity.xIndex.isEven ? EdgeInsets.only(top: 171.8) : null,
                width: width,
                height: width * 2.17173913,
                color: Colors.amberAccent,
                child: Column(
                  children: List.generate(10, (index) {
                    return Container(
                      width: width,
                      height: width * .217173913,
                      color: Color.from(alpha: index * 0.1, red: index * 0.1, green: index * 0.1, blue: index * 0.1),
                    );
                  }),
                ),
              );
            },
          ),
        ),
      );
}

class TwoDimensionalGridView extends TwoDimensionalScrollView {
  const TwoDimensionalGridView({
    super.key,
    super.primary,
    super.mainAxis = Axis.vertical,
    super.verticalDetails = const ScrollableDetails.vertical(),
    super.horizontalDetails = const ScrollableDetails.horizontal(),
    required TwoDimensionalChildBuilderDelegate delegate,
    this.padding, // *** ADDED PADDING PROPERTY ***
    super.cacheExtent,
    super.diagonalDragBehavior = DiagonalDragBehavior.none,
    super.dragStartBehavior = DragStartBehavior.start,
    super.keyboardDismissBehavior = ScrollViewKeyboardDismissBehavior.manual,
    super.clipBehavior = Clip.hardEdge,
  }) : super(delegate: delegate);

  // *** ADDED PADDING FIELD ***
  final EdgeInsets? padding;

  @override
  Widget buildViewport(
    BuildContext context,
    ViewportOffset verticalOffset,
    ViewportOffset horizontalOffset,
  ) {
    return TwoDimensionalGridViewport(
      horizontalOffset: horizontalOffset,
      horizontalAxisDirection: horizontalDetails.direction,
      verticalOffset: verticalOffset,
      verticalAxisDirection: verticalDetails.direction,
      mainAxis: mainAxis,
      delegate: delegate as TwoDimensionalChildBuilderDelegate,
      padding: padding, // *** PASS PADDING TO VIEWPORT ***
      cacheExtent: cacheExtent,
      clipBehavior: clipBehavior,
    );
  }
}

class TwoDimensionalGridViewport extends TwoDimensionalViewport {
  const TwoDimensionalGridViewport({
    super.key,
    required super.verticalOffset,
    required super.verticalAxisDirection,
    required super.horizontalOffset,
    required super.horizontalAxisDirection,
    required TwoDimensionalChildBuilderDelegate super.delegate,
    required super.mainAxis,
    this.padding, // *** ADDED PADDING PROPERTY ***
    super.cacheExtent,
    super.clipBehavior = Clip.hardEdge,
  });

  // *** ADDED PADDING FIELD ***
  final EdgeInsets? padding;

  @override
  RenderTwoDimensionalViewport createRenderObject(BuildContext context) {
    return RenderTwoDimensionalGridViewport(
      horizontalOffset: horizontalOffset,
      horizontalAxisDirection: horizontalAxisDirection,
      verticalOffset: verticalOffset,
      verticalAxisDirection: verticalAxisDirection,
      mainAxis: mainAxis,
      delegate: delegate as TwoDimensionalChildBuilderDelegate,
      childManager: context as TwoDimensionalChildManager,
      padding: padding, // *** PASS PADDING TO RENDER OBJECT ***
      cacheExtent: cacheExtent,
      clipBehavior: clipBehavior,
    );
  }

  @override
  void updateRenderObject(
    BuildContext context,
    RenderTwoDimensionalGridViewport renderObject,
  ) {
    renderObject
      ..horizontalOffset = horizontalOffset
      ..horizontalAxisDirection = horizontalAxisDirection
      ..verticalOffset = verticalOffset
      ..verticalAxisDirection = verticalAxisDirection
      ..mainAxis = mainAxis
      ..delegate = delegate
      ..padding = padding // *** UPDATE PADDING ON RENDER OBJECT ***
      ..cacheExtent = cacheExtent
      ..clipBehavior = clipBehavior;
  }
}

class RenderTwoDimensionalGridViewport extends RenderTwoDimensionalViewport {
  RenderTwoDimensionalGridViewport({
    required super.horizontalOffset,
    required super.horizontalAxisDirection,
    required super.verticalOffset,
    required super.verticalAxisDirection,
    required TwoDimensionalChildBuilderDelegate delegate,
    required super.mainAxis,
    required super.childManager,
    EdgeInsets? padding, // *** ADDED PADDING PROPERTY ***
    super.cacheExtent,
    super.clipBehavior = Clip.hardEdge,
  })  : _padding = padding,
        super(delegate: delegate);

  // *** ADDED PADDING GETTER/SETTER ***
  EdgeInsets? get padding => _padding;
  EdgeInsets? _padding;
  set padding(EdgeInsets? value) {
    if (_padding == value) {
      return;
    }
    _padding = value;
    markNeedsLayout();
  }

  @override
  void layoutChildSequence() {
    // *** MODIFIED THIS METHOD TO ACCOUNT FOR PADDING ***
    final double horizontalPixels = horizontalOffset.pixels;
    final double verticalPixels = verticalOffset.pixels;
    final double viewportWidth = viewportDimension.width + cacheExtent;
    final double viewportHeight = viewportDimension.height + cacheExtent;
    final TwoDimensionalChildBuilderDelegate builderDelegate = delegate as TwoDimensionalChildBuilderDelegate;

    // Resolve padding based on text direction
    final EdgeInsets resolvedPadding = _padding ?? EdgeInsets.zero;

    const double tileWidth = width * 1.2;
    const double tileHeight = width * 2.17173913 * 1.2;

    final int maxRowIndex = builderDelegate.maxYIndex!;
    final int maxColumnIndex = builderDelegate.maxXIndex!;

    // Adjust the pixel offsets for layout calculation by the padding amount
    final double effectiveHorizontalPixels = horizontalPixels - resolvedPadding.left;
    final double effectiveVerticalPixels = verticalPixels - resolvedPadding.top;

    final int leadingColumn = math.max((effectiveHorizontalPixels / tileWidth).floor(), 0);
    final int leadingRow = math.max((effectiveVerticalPixels / tileHeight).floor(), 0);
    final int trailingColumn = math.min(
      ((effectiveHorizontalPixels + viewportWidth) / tileWidth).ceil(),
      maxColumnIndex,
    );
    final int trailingRow = math.min(
      ((effectiveVerticalPixels + viewportHeight) / tileHeight).ceil(),
      maxRowIndex,
    );

    // The first child's offset is its position in the grid, minus the scroll offset, plus the padding.
    double xLayoutOffset = (leadingColumn * tileWidth) - horizontalPixels + resolvedPadding.left;
    for (int column = leadingColumn; column <= trailingColumn; column++) {
      double yLayoutOffset = (leadingRow * tileHeight) - verticalPixels + resolvedPadding.top;
      for (int row = leadingRow; row <= trailingRow; row++) {
        final ChildVicinity vicinity = ChildVicinity(
          xIndex: column,
          yIndex: row,
        );
        final RenderBox child = buildOrObtainChildFor(vicinity)!;
        child.layout(constraints.loosen());

        parentDataOf(child).layoutOffset = Offset(xLayoutOffset, yLayoutOffset);
        yLayoutOffset += tileHeight;
      }
      xLayoutOffset += tileWidth;
    }

    // Adjust the scroll extents by the total padding
    final double verticalExtent = tileHeight * (maxRowIndex + 1) + resolvedPadding.vertical;
    verticalOffset.applyContentDimensions(
      0.0,
      clampDouble(
        verticalExtent - viewportDimension.height,
        0.0,
        double.infinity,
      ),
    );
    final double horizontalExtent = tileWidth * (maxColumnIndex + 1) + resolvedPadding.horizontal;
    horizontalOffset.applyContentDimensions(
      0.0,
      clampDouble(
        horizontalExtent - viewportDimension.width,
        0.0,
        double.infinity,
      ),
    );
  }
}
