import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:otlob/core/utils/assets.dart';
import 'package:otlob/feature/cart/data/entity/cart_item_entity.dart';
import 'package:otlob/feature/cart/presentation/manager/cart_item/cart_item_cubit.dart';
import 'package:otlob/feature/cart/presentation/views/widgets/cart_item_couter.dart';

class CartItem extends StatelessWidget {
  const CartItem({super.key, required this.cartItemEntity});
  final CartItemEntity cartItemEntity;
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CartItemCubit, CartItemState>(
      buildWhen: (previous, current) {
        if (current is CartItemUpdated) {
          if (current.cartItem == cartItemEntity) {
            return true;
          }
        }
        return false;
      },
      builder: (context, state) {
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
                    image:
                        cartItemEntity.productEntitiyCartItem.foodImage != null
                        ? MemoryImage(
                            cartItemEntity.productEntitiyCartItem.foodImage!,

                            // width: double.infinity,
                          )
                        : AssetImage(Assets.imagePasta),
                    fit: BoxFit.fill,
                  ),
                ),
              ),
              title: Text(
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                cartItemEntity.productEntitiyCartItem.foodDescretion ?? "فطير ",
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              subtitle: Text(
                '${cartItemEntity.calItemTotalPrice()} جنية',
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                ),
              ),
              trailing: CartItemCounter(cartItemEntity: cartItemEntity),
            ),

            Divider(color: Colors.grey, height: 10),
          ],
        );
      },
    );
  }
}
