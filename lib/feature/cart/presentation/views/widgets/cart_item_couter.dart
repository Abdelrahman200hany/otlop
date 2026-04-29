import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:otlob/core/utils/app_style.dart';
import 'package:otlob/core/widgets/counter_buttom.dart';
import 'package:otlob/feature/cart/data/entity/cart_item_entity.dart';
import 'package:otlob/feature/cart/presentation/manager/cart_cubit/cart_cubit.dart';
import 'package:otlob/feature/cart/presentation/manager/cart_item/cart_item_cubit.dart';

class CartItemCounter extends StatelessWidget {
  const CartItemCounter({super.key, required this.cartItemEntity});

  final CartItemEntity cartItemEntity;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        CounterButtom(
          isIncrement: true,
          onTap: () {
            cartItemEntity.incrementquntity();
            context.read<CartItemCubit>().updateCartItem(
              cartItem: cartItemEntity,
            );
          },
        ),
        SizedBox(width: 4),
        Text(
          cartItemEntity.quntity.toString(),
          style: AppStyle.styleSRegular16(context),
        ),
        SizedBox(width: 4),
        CounterButtom(
          isIncrement: false,
          onTap: () {
            cartItemEntity.decrementquntity();
       
            if (cartItemEntity.quntity == 0) {
              context.read<CartCubit>().deleteFromCart(cartItemEntity);
            }
                 context.read<CartItemCubit>().updateCartItem(
              cartItem: cartItemEntity,
            );
          },
        ),
      ],
    );
  }
}
