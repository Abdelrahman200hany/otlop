import 'package:flutter/material.dart';
import 'package:otlob/feature/home/presentation/views/product_item_details_view.dart';
import 'package:otlob/feature/home/presentation/views/widgets/most_popular_food_item.dart';

class NewestProductItemsList extends StatelessWidget {
  const NewestProductItemsList({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 185,

      child: ListView.builder(
        physics: BouncingScrollPhysics(),
        scrollDirection: Axis.horizontal,
        itemCount: 8,
        itemBuilder: (context, index) => Padding(
          padding: EdgeInsets.only(left: 12),
          child: GestureDetector(
            onTap: () {
              Navigator.pushNamed(context, ProductItemDetailsView.routeName);
            },
            child: ProdcutItemShapeTwo(containerHight: 90, containerWidth: 170),
          ),
        ),
      ),
    );
  }
}
