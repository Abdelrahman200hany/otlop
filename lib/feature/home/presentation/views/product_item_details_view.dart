import 'package:flutter/material.dart';
import 'package:otlob/feature/home/domain/entries/product_entitiy.dart';
import 'package:otlob/feature/home/presentation/views/widgets/product_item_details_view_body.dart';

class ProductItemDetailsView extends StatelessWidget {
  const ProductItemDetailsView({super.key, required this.producItem});
  static const String routeName = 'productItemDetailsView';
  final ProductEntitiy producItem;
  @override
  Widget build(BuildContext context) {
    return ProductItemDetailsViewBody(productitem: producItem);
  }
}
