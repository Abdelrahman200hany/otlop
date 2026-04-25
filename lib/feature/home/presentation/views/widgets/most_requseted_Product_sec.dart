import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:otlob/core/services/servies_locator.dart';
import 'package:otlob/feature/home/domain/repo/home_repo.dart';
import 'package:otlob/feature/home/presentation/manager/product_cubit/product_cubit.dart';
import 'package:otlob/feature/home/presentation/views/widgets/most_requestt_product_item_sec_bloc_builder.dart';

class MostRequestProductItemSec extends StatelessWidget {
  const MostRequestProductItemSec({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          ProductCubit(getIt.get<HomeRepo>())..getAllProdcuts(),
      child: const MostRequestProductItemSecBlocBuilder(),
    );
  }
}
