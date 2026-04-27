import 'package:flutter/material.dart';
import 'package:otlob/feature/home/domain/entries/product_entitiy.dart';
import 'package:otlob/feature/home/presentation/views/widgets/see_all_product_view.dart';

class SeeAllProduct extends StatelessWidget {
  const SeeAllProduct({super.key, required this.productList});
  static const String routeName = 'seeAllProduct';
  final List<ProductEntitiy> productList;

  @override
  Widget build(BuildContext context) {
    return SeeAllProductView(productList: productList);
  }
}
