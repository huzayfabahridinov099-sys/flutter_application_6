import 'package:flutter/material.dart';
import 'package:flutter_application_6/util/progress_bar.dart';

class MyStoryBars extends StatelessWidget {
List<double> persentWatched = [];

MyStoryBars({required this.persentWatched, required List<double> percentWatched});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(top: 60, left: 8, right: 8),
      child: Row(
        children: [
          Expanded(
            child: MyProgressBar(percentWatched: persentWatched[0]),
            ),
          Expanded(
            child: MyProgressBar(percentWatched: persentWatched[1]),
            ),
          Expanded(
            child: MyProgressBar(percentWatched: persentWatched[2]),
            ),
        ],
      ),
    );
  }
}
