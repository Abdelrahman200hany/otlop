import 'package:flutter/material.dart';
import 'package:otlob/feature/home/domain/entries/product_entitiy.dart';
import 'package:otlob/feature/home/presentation/views/product_item_details_view.dart';
import 'package:otlob/feature/home/presentation/views/widgets/product_item_shape_one.dart';

class SeeAllProductsList extends StatelessWidget {
  const SeeAllProductsList({super.key, required this.productList});
  final List<ProductEntitiy> productList;

  @override
  Widget build(BuildContext context) {
    return SliverGrid.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 16,
        childAspectRatio: 150 / 210,
      ),
      itemBuilder: (context, index) => GestureDetector(
        onTap: () {
          Navigator.pushNamed(
            context,
            ProductItemDetailsView.routeName,
            arguments: productList[index],
          );
        },
        child: ProductItemShapeOneGrid(productItem: productList[index]),
      ),
      itemCount: productList.length,
    );
  }
}
