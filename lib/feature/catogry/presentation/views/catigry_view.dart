import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:otlob/core/services/servies_locator.dart';
import 'package:otlob/feature/catogry/presentation/views/widgets/catogry_view_body.dart';
import 'package:otlob/feature/home/domain/repo/home_repo.dart';
import 'package:otlob/feature/home/presentation/manager/product_cubit/product_cubit.dart';

class CatogryView extends StatelessWidget {
  const CatogryView({super.key});
  static const String routeName = 'catogryView';

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ProductCubit(getIt.get<HomeRepo>())..getAllProdcuts(),
      child: const CatogryViewBody(),
    );
  }
}
