import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:otlob/core/widgets/custom_text_bottom_with_background.dart';
import 'package:otlob/feature/cart/presentation/manager/cart_cubit/cart_cubit.dart';
import 'package:otlob/feature/cart/presentation/manager/cart_item/cart_item_cubit.dart';
import 'package:otlob/feature/check_out/presentation/views/check_out_view.dart';

class CustomCartPayButtom extends StatelessWidget {
  const CustomCartPayButtom({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CartItemCubit, CartItemState>(
      builder: (context, state) {
        return Visibility(
          visible: context
              .watch<CartCubit>()
              .cartEntityList
              .itemsList
              .isNotEmpty,
          child: CustomTextBottomWithBackground(
            text:
                '${context.watch<CartCubit>().cartEntityList.calTotalPriceWithDelivery()} جنيه ادفع الان',
            ontap: () {
              Navigator.pushNamed(context, CheckOutView.routeName);
            },
          ),
        );
      },
    );
  }
}
