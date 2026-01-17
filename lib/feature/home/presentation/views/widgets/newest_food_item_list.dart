import 'package:flutter/material.dart';
import 'package:otlob/feature/home/presentation/views/widgets/newest_food_item.dart';

class NewestFoodItemList extends StatelessWidget {
  const NewestFoodItemList({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverList.builder(
      itemCount: 3,

      itemBuilder: (context, index) => Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: NewestFoodItem(),
      ),
    );
  }
}
