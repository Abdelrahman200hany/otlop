import 'package:flutter/material.dart';
import 'package:otlob/feature/on_boarding/presentation/views/widgets/doits_item.dart';

class DoitsList extends StatelessWidget {
  const DoitsList({
    super.key,
    required this.isActive,
    required this.itemsListcounter,
  });
  final int isActive;
  final int itemsListcounter;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(
        itemsListcounter,
        (index) => Padding(
          padding: const EdgeInsets.only(right: 4),
          child: DoitsItem(isActive: isActive == index),
        ),
      ),
    );
  }
}

//  [
//         DoitsItem(isActive: isActive==0? true:false),
//         SizedBox(width: 8),
//         DoitsItem(isActive: isActive==1? true:false),
//       ],
