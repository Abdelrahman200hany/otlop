import 'package:flutter/material.dart';
import 'package:otlob/core/utils/app_style.dart';
import 'package:otlob/core/widgets/counter_custom_widget.dart';

class CartItemCounter extends StatefulWidget {
  const CartItemCounter({super.key});

  @override
  State<CartItemCounter> createState() =>
      _CartItemCounterState();
}

class _CartItemCounterState
    extends State<CartItemCounter> {
  int counter = 0;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        CounterCustomWidget(
          isIncrement: true,
          onTap: () {
            counter++;

            setState(() {});
          },
        ),
        const SizedBox(width: 10),
        Text('$counter', style: AppStyle.styleBold23(context)),
        const SizedBox(width: 10),
        CounterCustomWidget(
          isIncrement: false,
          onTap: () {
            if (counter > 0) {
              counter--;
            }
            setState(() {});
          },
        ),
      ],
    );
  }
}
