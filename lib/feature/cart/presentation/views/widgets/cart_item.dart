import 'package:flutter/material.dart';
import 'package:otlob/core/utils/assets.dart';
import 'package:otlob/feature/cart/presentation/views/widgets/cart_item_counter.dart';

class CartItem extends StatelessWidget {
  const CartItem({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,

      children: [
        ListTile(
          leading: Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              image: DecorationImage(
                image: AssetImage(Assets.imagePazzi),
                fit: BoxFit.fill,
              ),
            ),
          ),
          title: Text(
            'بيتزا ',
            style: TextStyle(
              color: Colors.black,
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          subtitle: Text(
            '200 جنية',
            style: TextStyle(
              color: Colors.grey,
              fontSize: 14,
              fontWeight: FontWeight.w400,
            ),
          ),
          trailing: CartItemCounter(),
        ),

        Divider(
        color: Colors.grey,
        height: 10,
        ),
      ],
    );
  }
}
