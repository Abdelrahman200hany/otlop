import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:otlob/core/consts/consts.dart';
import 'package:otlob/core/widgets/custom_app_bar.dart';
import 'package:otlob/feature/cart/presentation/manager/cart_cubit/cart_cubit.dart';
import 'package:otlob/feature/cart/presentation/views/widgets/cart_header.dart';
import 'package:otlob/feature/cart/presentation/views/widgets/cart_items_list.dart';
import 'package:otlob/feature/cart/presentation/views/widgets/cart_total_price_payment_details.dart';
import 'package:otlob/feature/cart/presentation/views/widgets/custom_cart_pay_buttom.dart';

class CartViewBody extends StatelessWidget {
  const CartViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'السلة'),
      body: Stack(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: kHoriztailPadding),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  SizedBox(height: 24),
                  CartHeader(),
                  SizedBox(height: 24),
                  CartItemsList(
                    cartitem: context.watch<CartCubit>().cartEntityList.itemsList,
                  ),
              
                  SizedBox(height: 12),
                  CartTotalPricePaymentDatails(),
                  SizedBox(height: 24),
                       CustomCartPayButtom(),
                        SizedBox(height: 24),
                ],
              ),
            ),
          ),
     
        ],
      ),
    );
  }
}
