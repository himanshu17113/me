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
    final projectImage = Expanded(flex: 5, child: Visual(lightColor: lightColor, darkColor: darkColor, padding: EdgeInsets.all(screenWidth * .02)));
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

const spcing = 45.0;
// A constant used to create a rounded superellipse border shape.
const double kSuperellipseRadius = 56.0;

/// The top-level widget that provides the visual decoration and holds the grid.
class Visual extends StatelessWidget {
  const Visual({
    required this.lightColor,
    required this.darkColor,
    this.padding = EdgeInsets.zero, // The new padding variable
    super.key,
  });

  final Color lightColor;
  final Color darkColor;

  /// The padding to apply around the grid. Defaults to EdgeInsets.zero.
  final EdgeInsets padding;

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
          padding: padding, // Pass the padding down to the grid view.
          cacheExtent: 1000,
          runSpacing: 0,
          spacing: spcing,
          diagonalDragBehavior: DiagonalDragBehavior.free,
          delegate: TwoDimensionalChildBuilderDelegate(
            maxXIndex: 2,
            maxYIndex: 1,
            builder: (BuildContext context, ChildVicinity vicinity) {
              
              return Container(
                width: spcing * 4,
                height: spcing * 4 * 2.17173913,
                color: Colors.amberAccent,
                child: Center(child: Text('Row ${vicinity.yIndex}: Column ${vicinity.xIndex}')),
              );
            },
          ),
        ),
      );
}

/// A custom scroll view that arranges children in a two-dimensional grid.
class TwoDimensionalGridView extends TwoDimensionalScrollView {
  const TwoDimensionalGridView({
    required TwoDimensionalChildBuilderDelegate delegate,
    this.padding = EdgeInsets.zero,
    super.key,
    super.primary,
    super.mainAxis = Axis.vertical,
    super.verticalDetails = const ScrollableDetails.vertical(),
    super.horizontalDetails = const ScrollableDetails.horizontal(),
    this.spacing = 0.0,
    this.runSpacing = 0.0,
    super.cacheExtent,
    super.diagonalDragBehavior = DiagonalDragBehavior.none,
    super.dragStartBehavior = DragStartBehavior.start,
    super.keyboardDismissBehavior = ScrollViewKeyboardDismissBehavior.manual,
    super.clipBehavior = Clip.hardEdge,
  }) : super(delegate: delegate);

  /// The padding to apply around the grid content.
  final EdgeInsets padding;
  final double spacing;
  final double runSpacing;

  @override
  Widget buildViewport(
    BuildContext context,
    ViewportOffset verticalOffset,
    ViewportOffset horizontalOffset,
  ) =>
      TwoDimensionalGridViewport(
        horizontalOffset: horizontalOffset,
        horizontalAxisDirection: horizontalDetails.direction,
        verticalOffset: verticalOffset,
        verticalAxisDirection: verticalDetails.direction,
        mainAxis: mainAxis,
        delegate: delegate as TwoDimensionalChildBuilderDelegate,
        padding: padding,
        spacing: spacing,
        runSpacing: runSpacing,
        cacheExtent: cacheExtent,
        clipBehavior: clipBehavior,
      );
}

/// The viewport for the two-dimensional grid, responsible for building the render object.
class TwoDimensionalGridViewport extends TwoDimensionalViewport {
  const TwoDimensionalGridViewport({
    required super.verticalOffset,
    required super.verticalAxisDirection,
    required super.horizontalOffset,
    required super.horizontalAxisDirection,
    required TwoDimensionalChildBuilderDelegate super.delegate,
    required super.mainAxis,
    this.padding = EdgeInsets.zero,
    super.key,
    this.spacing = 0.0,
    this.runSpacing = 0.0,
    super.cacheExtent,
    super.clipBehavior = Clip.hardEdge,
  });

  final EdgeInsets padding;
  final double spacing;
  final double runSpacing;

  @override
  RenderTwoDimensionalViewport createRenderObject(BuildContext context) => RenderTwoDimensionalGridViewport(
        horizontalOffset: horizontalOffset,
        horizontalAxisDirection: horizontalAxisDirection,
        verticalOffset: verticalOffset,
        verticalAxisDirection: verticalAxisDirection,
        mainAxis: mainAxis,
        delegate: delegate as TwoDimensionalChildBuilderDelegate,
        childManager: context as TwoDimensionalChildManager,
        padding: padding,
        spacing: spacing,
        runSpacing: runSpacing,
        cacheExtent: cacheExtent,
        clipBehavior: clipBehavior,
      );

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
      ..padding = padding
      ..spacing = spacing
      ..runSpacing = runSpacing
      ..cacheExtent = cacheExtent
      ..clipBehavior = clipBehavior;
  }
}

/// The render object that handles the layout and painting of the grid.
class RenderTwoDimensionalGridViewport extends RenderTwoDimensionalViewport {
  RenderTwoDimensionalGridViewport({
    required super.horizontalOffset,
    required super.horizontalAxisDirection,
    required super.verticalOffset,
    required super.verticalAxisDirection,
    required TwoDimensionalChildBuilderDelegate delegate,
    required super.mainAxis,
    required super.childManager,
    EdgeInsets padding = EdgeInsets.zero,
    double spacing = 0.0,
    double runSpacing = 0.0,
    super.cacheExtent,
    super.clipBehavior = Clip.hardEdge,
  })  : _padding = padding,
        _spacing = spacing,
        _runSpacing = runSpacing,
        super(delegate: delegate);

  EdgeInsets _padding;
  double _spacing;
  double _runSpacing;

  EdgeInsets get padding => _padding;
  set padding(EdgeInsets value) {
    if (_padding != value) {
      _padding = value;
      markNeedsLayout();
    }
  }

  double get spacing => _spacing;
  set spacing(double value) {
    if (_spacing != value) {
      _spacing = value;
      markNeedsLayout();
    }
  }

  double get runSpacing => _runSpacing;
  set runSpacing(double value) {
    if (_runSpacing != value) {
      _runSpacing = value;
      markNeedsLayout();
    }
  }

  @override
  void layoutChildSequence() {
    final double horizontalPixels = horizontalOffset.pixels;
    final double verticalPixels = verticalOffset.pixels;
    final double viewportWidth = viewportDimension.width + cacheExtent;
    final double viewportHeight = viewportDimension.height + cacheExtent;
    final TwoDimensionalChildBuilderDelegate builderDelegate = delegate as TwoDimensionalChildBuilderDelegate;

    final int maxRowIndex = builderDelegate.maxYIndex!;
    final int maxColumnIndex = builderDelegate.maxXIndex!;

    const double itemWidth = spcing * 4;
    const double itemHeight = itemWidth * 2.17173913;
    final double totalItemWidth = itemWidth + spacing;
    final double totalItemHeight = itemHeight + runSpacing;

    // Adjust scroll offsets to account for padding. This treats the padded area
    // as part of the scrollable extent but lays out children inside it.
    final double paddedHorizontalPixels = horizontalPixels - padding.left;
    final double paddedVerticalPixels = verticalPixels - padding.top;

    // Calculate the visible range of children, accounting for the padding offset.
    final int leadingColumn = math.max(0, (paddedHorizontalPixels / totalItemWidth).floor());
    final int leadingRow = math.max(0, (paddedVerticalPixels / totalItemHeight).floor());
    final int trailingColumn = math.min(
      maxColumnIndex,
      ((paddedHorizontalPixels + viewportWidth) / totalItemWidth).ceil(),
    );
    final int trailingRow = math.min(
      maxRowIndex,
      ((paddedVerticalPixels + viewportHeight) / totalItemHeight).ceil(),
    );

    // Layout the visible children.
    double xLayoutOffset = padding.left + (leadingColumn * totalItemWidth) - horizontalOffset.pixels;
    for (int column = leadingColumn; column <= trailingColumn; column++) {
      double yLayoutOffset = padding.top + (leadingRow * totalItemHeight) - verticalOffset.pixels;
      for (int row = leadingRow; row <= trailingRow; row++) {
        final ChildVicinity vicinity = ChildVicinity(xIndex: column, yIndex: row);
        final RenderBox child = buildOrObtainChildFor(vicinity)!;
        child.layout(constraints.loosen());

        parentDataOf(child).layoutOffset = Offset(xLayoutOffset, yLayoutOffset);
        yLayoutOffset += totalItemHeight;
      }
      xLayoutOffset += totalItemWidth;
    }

    // Calculate the total scroll extent including the content and padding.
    final double horizontalContentExtent = (itemWidth * (maxColumnIndex + 1)) + (spacing * maxColumnIndex);
    final double horizontalExtent = horizontalContentExtent + padding.horizontal;
    horizontalOffset.applyContentDimensions(
      0.0,
      clampDouble(horizontalExtent - viewportDimension.width, 0.0, double.infinity),
    );

    final double verticalContentExtent = (itemHeight * (maxRowIndex + 1)) + (runSpacing * maxRowIndex);
    final double verticalExtent = verticalContentExtent + padding.vertical;
    verticalOffset.applyContentDimensions(
      0.0,
      clampDouble(verticalExtent - viewportDimension.height, 0.0, double.infinity),
    );
  }
}
