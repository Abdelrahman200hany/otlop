import 'package:flutter/material.dart';
import 'package:otlob/feature/check_out/presentation/views/widgets/check_out_completed_and_uncompleted_item.dart';

class CheckOutStepItem extends StatelessWidget {
  const CheckOutStepItem({
    super.key,
    required this.isCompleted,
    required this.stepName,
    required this.index,
  });
  final bool isCompleted;
  final String stepName;
  final int index;

  @override
  Widget build(BuildContext context) {
    return AnimatedCrossFade(
      firstChild: CheckOutcompletedItem(stepName: stepName),
      secondChild: CheckOutUncompletedItem(
        itemCounterStep: index,
        stepName: stepName,
      ),
      crossFadeState: isCompleted
          ? CrossFadeState.showFirst
          : CrossFadeState.showSecond,
      duration: const Duration(milliseconds: 300),
    );

    // isCompleted
    //     ? CheckOutcompletedItem(stepName: stepName)
    //     : CheckOutUncompletedItem(itemCounterStep: index, stepName: stepName);
  }
}
