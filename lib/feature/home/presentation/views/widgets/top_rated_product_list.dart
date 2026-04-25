import 'package:flutter/material.dart';
import 'package:otlob/feature/home/domain/entries/product_entitiy.dart';
import 'package:otlob/feature/home/presentation/views/product_item_details_view.dart';

import 'package:otlob/feature/home/presentation/views/widgets/most_popular_food_item.dart';

class TopRatedProductList extends StatelessWidget {
  const TopRatedProductList({super.key, required this.productList});

  final List<ProductEntitiy> productList;

  @override
  Widget build(BuildContext context) {
    return SliverList.builder(
      
      itemCount: productList.length,
      itemBuilder: (context, index) => Padding(
        padding: const EdgeInsets.only(bottom: 30),
        child: GestureDetector(
          onTap: () {
            Navigator.pushNamed(context, ProductItemDetailsView.routeName);
          },
          child: ProdcutItemShapeTwo(containerHight: 150 , itemProduct:productList[index]),
        ),
      ),
    );
  }
}
