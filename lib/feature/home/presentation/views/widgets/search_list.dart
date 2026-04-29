
import 'package:flutter/material.dart';
import 'package:otlob/feature/home/domain/entries/product_entitiy.dart';
import 'package:otlob/feature/home/presentation/views/product_item_details_view.dart';
import 'package:otlob/feature/home/presentation/views/widgets/product_item_shape_one.dart';

class SearchList extends StatelessWidget {
  const SearchList({super.key, required this.searchList});

  final List<ProductEntitiy> searchList;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      itemCount: searchList.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 16,
        childAspectRatio: 150 / 210,
      ),
      itemBuilder: (context, index) =>
          GestureDetector(
            
            onTap: (){
              Navigator.pushNamed(context, ProductItemDetailsView.routeName,arguments: searchList[index]);
            },
            child: ProductItemShapeOneGrid(productItem: searchList[index])),
    );
  }
}
