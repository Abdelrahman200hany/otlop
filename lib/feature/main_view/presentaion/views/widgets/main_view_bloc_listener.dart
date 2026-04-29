import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:otlob/core/helpers/build_snack_bar.dart';
import 'package:otlob/feature/cart/presentation/manager/cart_cubit/cart_cubit.dart';
import 'package:otlob/feature/main_view/presentaion/views/widgets/main_view_body.dart';

class MainViewBlocListener extends StatelessWidget {
  const MainViewBlocListener({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<CartCubit, CartState>(
      listener: (context, state) {
        if (state is CartAdded) {
          buildSuccessSnackBar(
            message: 'تم الاضافه الي السله ب نجاح ',
            context: context,
          );
        }
        if (state is CartDeleted) {
          buildSuccessSnackBar(
            message: 'تم حذف العنصر من السله ',
            context: context,
          );
        }
      },
      child: MainViewBody(),
    );
  }
}
