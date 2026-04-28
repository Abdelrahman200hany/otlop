import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:otlob/core/utils/app_style.dart';
import 'package:otlob/feature/cart/presentation/manager/cart_cubit/cart_cubit.dart';

class CartHeader extends StatelessWidget {
  const CartHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 36,
      decoration: BoxDecoration(color: const Color(0xFFEBF9F1)),
      child: Center(
        child: Text(
          'لديك  ${context.watch<CartCubit>().cartEntityList.itemsList.length} منتجات في السلة',
          style: AppStyle.styleSRegular13(
            context,
          ).copyWith(color: const Color(0xFF1B5E37) /* Green1-500 */),
        ),
      ),
    );
  }
}
