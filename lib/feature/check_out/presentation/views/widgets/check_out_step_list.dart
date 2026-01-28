import 'package:flutter/material.dart';
import 'package:otlob/feature/check_out/presentation/views/widgets/check_out_step_item.dart';

class CheckOutStepList extends StatelessWidget {
  const CheckOutStepList({
    super.key,
    required this.currentPageCounter,
    required this.controller,
  });

  final int currentPageCounter;
  final PageController controller;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(
        getSteps().length,
        (index) => Expanded(
          child: GestureDetector(
            onTap: () {
              controller.animateToPage(
                index,
                duration: Duration(milliseconds: 300),
                curve: Curves.easeIn,
              );
            },
            child: CheckOutStepItem(
              isCompleted: index <= currentPageCounter,
              stepName: getSteps()[index],
              index: index,
            ),
          ),
        ),
      ),
    );
  }

  List<String> getSteps() {
    return ['التجهيز', 'الدفع', 'المراجعه'];
  }
}
