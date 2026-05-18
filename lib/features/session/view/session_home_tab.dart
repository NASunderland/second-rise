import 'package:flutter/material.dart';
import 'package:second_rise/features/session/session.dart';
import 'package:second_rise/features/session/stage/segment/view/segment_view.dart';
import 'package:second_rise/features/session/stage/view/stage_timer_list.dart';

class SessionHomeTab extends StatelessWidget {
  const SessionHomeTab({super.key});

  @override
  Widget build(BuildContext context) {
    return const SingleChildScrollView(
      child: Column(
        children: [
          FocusedStageView(),
          StageTimerList(),
          StageMeasurementsGrid(),
          SegmentView(),
        ],
      ),
    );
  }
}
