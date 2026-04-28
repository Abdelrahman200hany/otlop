import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:otlob/core/utils/app_style.dart';
import 'package:otlob/feature/cart/presentation/manager/cart_cubit/cart_cubit.dart';

class CartTotalPricePaymentDatails extends StatelessWidget {
  const CartTotalPricePaymentDatails({super.key});

  @override
  Widget build(BuildContext context) {
    return Visibility(
      visible: context.read<CartCubit>().cartEntityList.itemsList.isNotEmpty,

      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,

        children: [
          Row(
            children: [
              Text(
                'المجموع الفرعي :',
                style: AppStyle.styleSRegular13(context),
              ),
              Spacer(),
              Text(
                '${context.watch<CartCubit>().cartEntityList.calTotalPrice()} جنيه',
                style: AppStyle.styleSRegular13(context),
              ),
            ],
          ),
          SizedBox(height: 8),
          Row(
            children: [
              Text('خدمة : ', style: AppStyle.styleSRegular13(context)),
              Spacer(),
              Text('12 جنيه', style: AppStyle.styleSRegular13(context)),
            ],
          ),
          SizedBox(height: 10),
          Divider(thickness: 1, color: Colors.grey.shade300),
          SizedBox(height: 10),

          Row(
            children: [
              Text(
                'المجموع النهائي :',
                style: AppStyle.styleBold16(
                  context,
                ).copyWith(color: Colors.black),
              ),
              Spacer(),
              Text(
                '${context.read<CartCubit>().cartEntityList.calTotalPrice() + 12} جنيه',
                style: AppStyle.styleBold16(
                  context,
                ).copyWith(color: Colors.black),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
