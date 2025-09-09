import 'dart:math';
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'project_container.dart';

class TwoDimensionalGridView extends TwoDimensionalScrollView {
  const TwoDimensionalGridView({
    required TwoDimensionalChildBuilderDelegate delegate,
    super.key,
    super.primary,
    super.mainAxis = Axis.vertical,
    super.verticalDetails = const ScrollableDetails.vertical(),
    super.horizontalDetails = const ScrollableDetails.horizontal(),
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
  ) =>
      TwoDimensionalGridViewport(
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

class TwoDimensionalGridViewport extends TwoDimensionalViewport {
  const TwoDimensionalGridViewport({
    required super.verticalOffset,
    required super.verticalAxisDirection,
    required super.horizontalOffset,
    required super.horizontalAxisDirection,
    required TwoDimensionalChildBuilderDelegate super.delegate,
    required super.mainAxis,
    super.key,
    this.padding, // *** ADDED PADDING PROPERTY ***
    super.cacheExtent,
    super.clipBehavior = Clip.hardEdge,
  });

  // *** ADDED PADDING FIELD ***
  final EdgeInsets? padding;

  @override
  RenderTwoDimensionalViewport createRenderObject(BuildContext context) => RenderTwoDimensionalGridViewport(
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
    const double tileHeight = width * 2.17173913 * 1.1;

    final int maxRowIndex = builderDelegate.maxYIndex!;
    final int maxColumnIndex = builderDelegate.maxXIndex!;

    // Adjust the pixel offsets for layout calculation by the padding amount
    final double effectiveHorizontalPixels = horizontalPixels - resolvedPadding.left;
    final double effectiveVerticalPixels = verticalPixels - resolvedPadding.top;

    final int leadingColumn = max((effectiveHorizontalPixels / tileWidth).floor(), 0);
    final int leadingRow = max((effectiveVerticalPixels / tileHeight).floor(), 0);
    final int trailingColumn = min(
      ((effectiveHorizontalPixels + viewportWidth) / tileWidth).ceil(),
      maxColumnIndex,
    );
    final int trailingRow = min(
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
        final RenderBox child = buildOrObtainChildFor(vicinity)!..layout(constraints.loosen());

        parentDataOf(child).layoutOffset = Offset(xLayoutOffset, yLayoutOffset);
        yLayoutOffset += tileHeight;
      }
      xLayoutOffset += tileWidth;
    }

    // Adjust the scroll extents by the total padding
    final double verticalExtent = tileHeight * (maxRowIndex + 1) + resolvedPadding.vertical;
    verticalOffset.applyContentDimensions(
      0,
      clampDouble(
        verticalExtent - viewportDimension.height,
        0,
        double.infinity,
      ),
    );
    final double horizontalExtent = tileWidth * (maxColumnIndex + 1) + resolvedPadding.horizontal;
    horizontalOffset.applyContentDimensions(
      0,
      clampDouble(
        horizontalExtent - viewportDimension.width,
        0,
        double.infinity,
      ),
    );
  }
}
