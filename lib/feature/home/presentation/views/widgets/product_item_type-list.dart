import 'package:flutter/material.dart';

import 'package:otlob/feature/home/presentation/views/widgets/product_item_type.dart';

class ProductItemTypeList extends StatelessWidget {
  const ProductItemTypeList({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 124,

      child: ListView.builder(
        physics: BouncingScrollPhysics(),
        scrollDirection: Axis.horizontal,
        itemCount: 10,

        itemBuilder: (context, index) =>
            Padding(padding: EdgeInsets.only(left: 10), child: ProductItemType()),
      ),
    );
  }
}
