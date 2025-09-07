import 'package:flutter/material.dart';

import '../../const.dart';

class Circles extends StatelessWidget {
  const Circles({
    super.key,
  });

  @override
  Widget build(BuildContext context) => SizedBox(
      width: mediaQueryData.size.width,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            decoration: BoxDecoration(shape: BoxShape.circle, color: Theme.of(context).colorScheme.secondaryContainer),
            width: 120,
            height: 120,
          ),

          // Container(
          //   width: 60,
          //   height: 50,
          //   decoration: BoxDecoration(
          //     color: Theme.of(context).colorScheme.secondaryContainer,
          //     borderRadius: BorderRadius.only(bottomRight: Radius.circular(90)),
          //   ),
          // ),
          Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(color: Theme.of(context).colorScheme.secondaryContainer.withAlpha(150), shape: BoxShape.circle),
          )
        ],
      ),
    );
}
