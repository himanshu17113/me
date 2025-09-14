import 'package:flutter/material.dart';

import 'two_dimension.dart';

const r = [41.8, 0.0, 68.8, 21.8, 0.0, 41.8, 0.0, 68.8, 21.8, 41.8, 0.0, 68.8, 21.8, 68.8, 21.8];
const width = 150.0;

class Projectveiw extends StatefulWidget {
  const Projectveiw({
    required this.isVisble,
    required this.projectImage,
    required this.color,
    super.key,
  });
  final bool isVisble;
  final Color color;
  final List<String> projectImage;

  @override
  State<Projectveiw> createState() => _ProjectveiwState();
}

class _ProjectveiwState extends State<Projectveiw> {
  late final ScrollController _verticalController;

  @override
  void initState() {
    _verticalController = ScrollController(initialScrollOffset: 600);
    y = getY(widget.projectImage.length);
    x = getX(widget.projectImage.length);
    super.initState();
  }

  @override
  void dispose() {
    _verticalController.dispose();
    super.dispose();
  }

  int getX(int value) => value > 32
      ? 9
      : value.isOdd
          ? (value ~/ (2))
          : value ~/ (2);
  int getY(int value) => value > 32 ? 3 : 1;
  int x = 3;
  int y = 1;
  @override
  Widget build(BuildContext context) {
    if (_verticalController.hasClients && _verticalController.offset >= 500 && widget.isVisble) {
      _verticalController.animateTo(
        0,
        duration: Durations.extralong4,
        curve: Curves.easeInOut,
      );
    }
    return TwoDimensionalGridView(
      cacheExtent: 1000,
      verticalDetails: ScrollableDetails.vertical(controller: _verticalController),
      diagonalDragBehavior: DiagonalDragBehavior.free,
      padding: const EdgeInsets.fromLTRB(60, 20, 100, 150),
      delegate: TwoDimensionalChildBuilderDelegate(
        maxXIndex: x,
        maxYIndex: y,
        builder: (BuildContext context, ChildVicinity vicinity) {
          final int index = vicinity.xIndex + (vicinity.yIndex * (x + 1));
          return !(widget.projectImage.length > index)
              ? const SizedBox.shrink()
              : Padding(
                  padding: EdgeInsets.only(top: r.elementAt(vicinity.xIndex)),
                  child: SizedBox(
                    width: width,
                    // height: width * 2.17173913,
                    child: ClipRSuperellipse(
                      borderRadius: BorderRadius.circular(12),
                      child: ColoredBox(
                        color: widget.color,
                        child: Padding(
                          padding: const EdgeInsets.all(4),
                          child: ClipRSuperellipse(
                              borderRadius: BorderRadius.circular(12), child: Image.asset(widget.projectImage.elementAt(index), fit: BoxFit.fitWidth)),
                        ),
                      ),
                    ),
                  ),
                );
        },
      ),
    );
  }
}
