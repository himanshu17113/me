import 'dart:math';

import 'package:flutter/material.dart';
import 'project_container.dart';
import 'two_dimension.dart';

const r = [41.8, 0.0, 68.8, 21.8];

class Visual extends StatefulWidget {
  const Visual({
    required this.lightColor,
    required this.darkColor,
    required this.isVisble,
    super.key,
  });
  final bool isVisble;
  final Color lightColor;
  final Color darkColor;

  @override
  State<Visual> createState() => _VisualState();
}

class _VisualState extends State<Visual> {
  late final ScrollController _verticalController;
  var pd = r.toList();
  @override
  void initState() {
    _verticalController = ScrollController(initialScrollOffset: 600);

    //  pd.shuffle();
    super.initState();
  }

  @override
  void dispose() {
    _verticalController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_verticalController.hasClients && widget.isVisble && _verticalController.offset >= 500) {
      _verticalController.animateTo(
        0,
        duration: const Duration(seconds: 2),
        curve: Curves.easeInOut,
      );
    }
    return Container(
      clipBehavior: Clip.hardEdge,
      decoration: ShapeDecoration(
        color: Theme.of(context).brightness == Brightness.dark ? widget.darkColor : null,
        gradient: Theme.of(context).brightness == Brightness.dark
            ? null
            : RadialGradient(
                colors: [
                  widget.lightColor.withAlpha(155), // Mid color
                  widget.lightColor.withAlpha(175), // Mid color
                  widget.lightColor.withAlpha(200), // Mid color
                  widget.lightColor.withAlpha(235),
                  widget.lightColor, // Outer color
                ],
                stops: const [0.2, 0.4, 0.6, 0.8, 1.0], // Control the gradient spread
              ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(56)),
      ),
      // The TwoDimensionalGridView is now the child of the Container.
      child: TwoDimensionalGridView(
        cacheExtent: 1000,
        verticalDetails: ScrollableDetails.vertical(controller: _verticalController),
        diagonalDragBehavior: DiagonalDragBehavior.free,
        padding: const EdgeInsets.fromLTRB(60, 40, 100, 150),
        delegate: TwoDimensionalChildBuilderDelegate(
          maxXIndex: 3,
          maxYIndex: 1,
          builder: (BuildContext context, ChildVicinity vicinity) => Container(
            margin: EdgeInsets.only(top: pd.elementAt(vicinity.xIndex)),
            width: width,
            height: width * 2.17173913,
            color: Colors.amberAccent,
            child: Stack(
              children: [
                Column(
                  children: List.generate(
                      10,
                      (index) => Container(
                            width: width,
                            height: width * .217173913,
                            color: Color.from(alpha: index * 0.2, red: index * 0.5, green: index * 0.1, blue: index * 0.4),
                          )),
                ),
                Text(
                  (pd.elementAt(vicinity.xIndex)).toString(),
                  style: TextStyle(color: Colors.cyan, fontSize: 100),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
