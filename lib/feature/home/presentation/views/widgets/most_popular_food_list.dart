import 'package:flutter/material.dart';

import 'package:otlob/feature/home/presentation/views/widgets/most_popular_food_item.dart';

class MostPopularFoodList extends StatelessWidget {
  const MostPopularFoodList({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverList.builder(
          itemCount: 3,
      itemBuilder: (context, index) => Padding(
        padding: const EdgeInsets.only(bottom: 30),
        child: MostPopularFoodItem(containerHight: 150,),
      ),
  
    );
  }
}
