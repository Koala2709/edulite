import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/focus_timer_provider.dart';

class FocusTimerBubble extends StatelessWidget {
  const FocusTimerBubble({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<FocusTimerProvider>(
      builder: (context, timer, _) {
        // Only show bubble if timer is active
        if (!timer.isActive) {
          return SizedBox.shrink();
        }

        return FloatingActionButton.extended(
          onPressed: timer.startPause,
          icon: Icon(timer.isRunning ? Icons.pause : Icons.play_arrow),
          label: Text(timer.formattedTime),
        );
      },
    );
  }
}
