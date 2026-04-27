import 'package:flutter/material.dart';
import 'package:otlob/feature/home/domain/entries/product_entitiy.dart';
import 'package:otlob/feature/home/presentation/views/product_item_details_view.dart';
import 'package:otlob/feature/home/presentation/views/widgets/product_item_shape_one.dart';

class SuggestionProductList extends StatelessWidget {
  const SuggestionProductList({super.key, required this.productList});
  final List<ProductEntitiy> productList;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 230,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,

        itemCount: productList.length,
        itemBuilder: (context, index) => Padding(
          padding: EdgeInsetsGeometry.only(left: 8),
          child: GestureDetector(
            onTap: () {
              Navigator.pushNamed(
                context,
                ProductItemDetailsView.routeName,
                arguments: productList[index],
              );
            },
            child: ProductItemShapeOneList(productitem: productList[index]),
          ),
        ),
      ),
    );
  }
}
