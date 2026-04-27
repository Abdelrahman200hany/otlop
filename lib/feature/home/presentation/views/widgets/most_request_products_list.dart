import 'package:flutter/material.dart';
import 'package:otlob/feature/home/domain/entries/product_entitiy.dart';
import 'package:otlob/feature/home/presentation/views/product_item_details_view.dart';
import 'package:otlob/feature/home/presentation/views/widgets/product_item_shape_three.dart';

class MostRequestProductItemslist extends StatelessWidget {
  const MostRequestProductItemslist({super.key, required this.productList});
  final List<ProductEntitiy> productList;
  @override
  Widget build(BuildContext context) {
    return SliverList.builder(
      itemCount: 2,

      itemBuilder: (context, index) => Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: GestureDetector(
          onTap: () {
            Navigator.pushNamed(
              context,
              ProductItemDetailsView.routeName,
              arguments: productList[index],
            );
          },
          child: ProdcutItemShapethree(itemProduct: productList[index]),
        ),
      ),
    );
  }
}
