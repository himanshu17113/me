import 'package:flutter/material.dart';
import '../../../const.dart';
import '../../widget/circles.dart';
import 'fotter.dart';
import 'intro.dart';
import 'projects.dart';

class Lhome extends StatelessWidget {
  const Lhome({required this.scrollController, super.key});
  final ScrollController scrollController;

  @override
  Widget build(BuildContext context) => SizedBox(
        height: screenHeight,
        child: SingleChildScrollView(
          restorationId: 'homeList',
          physics: const ClampingScrollPhysics(),
          controller: scrollController,
          child: const Column(
            children: [
              Circles(),
              Intro(),
              Projects(),
              Footer(),
            ],
          ),
        ),
      );
}
