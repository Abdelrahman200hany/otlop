import 'package:flutter/material.dart';
import 'package:otlob/feature/cart/data/entity/cart_item_entity.dart';
import 'package:otlob/feature/cart/presentation/views/widgets/cart_item.dart';

class CartItemsList extends StatelessWidget {
  const CartItemsList({super.key, required this.cartitem});
  final List<CartItemEntity> cartitem;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      itemCount: cartitem.length,

      itemBuilder: (context, index) => Padding(
        padding: EdgeInsets.only(bottom: 12),
        child: CartItem(cartItemEntity: cartitem[index]),
      ),
    );
  }
}
