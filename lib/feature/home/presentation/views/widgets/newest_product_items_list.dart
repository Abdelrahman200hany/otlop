import 'package:flutter/material.dart';
import 'package:otlob/feature/home/domain/entries/product_entitiy.dart';
import 'package:otlob/feature/home/presentation/views/product_item_details_view.dart';
import 'package:otlob/feature/home/presentation/views/widgets/product_item_shape_two.dart';

class NewestProductItemsList extends StatelessWidget {
  const NewestProductItemsList({super.key, required this.productList});
  final List<ProductEntitiy> productList;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 185,

      child: ListView.builder(
        physics: BouncingScrollPhysics(),
        scrollDirection: Axis.horizontal,
        itemCount: productList.length,
        itemBuilder: (context, index) => Padding(
          padding: EdgeInsets.only(left: 12),
          child: GestureDetector(
            onTap: () {
              Navigator.pushNamed(
                context,
                ProductItemDetailsView.routeName,
                arguments: productList[index],
              );
            },
            child: ProdcutItemShapeTwo(
              containerHight: 90,
              containerWidth: 170,
              itemProduct: productList[index],
            ),
          ),
        ),
      ),
    );
  }
}
