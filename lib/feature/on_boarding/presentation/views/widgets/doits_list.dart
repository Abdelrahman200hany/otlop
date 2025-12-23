import 'package:flutter/material.dart';
import 'package:otlob/feature/on_boarding/presentation/views/widgets/doits_item.dart';

class DoitsList extends StatelessWidget {
  const DoitsList({super.key, required this.isActive});
 final int isActive ;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        DoitsItem(isActive: isActive==0? true:false),
        SizedBox(width: 8),
        DoitsItem(isActive: isActive==1? true:false),
      ],
    );
  }
}
