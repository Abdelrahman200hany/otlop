import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:otlob/core/helpers/build_snack_bar.dart';
import 'package:otlob/core/helpers/dummy_products.dart';
import 'package:otlob/feature/home/presentation/manager/product_cubit/product_cubit.dart';
import 'package:otlob/feature/home/presentation/views/see_all_product.dart';
import 'package:otlob/feature/home/presentation/views/widgets/most_request_products_list.dart';
import 'package:otlob/feature/home/presentation/views/widgets/see_more_widget.dart';
import 'package:skeletonizer/skeletonizer.dart';

class MostRequestProductItemSecBlocBuilder extends StatelessWidget {
  const MostRequestProductItemSecBlocBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ProductCubit, ProductState>(
      listener: (context, state) {
        if (state is ProductFaulire) {
          buildErrorSnackBar(message: state.errorMessage, context: context);
        }
      },
      builder: (context, state) {
        if (state is ProductSuccess) {
          return SliverMainAxisGroup(
            slivers: [
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 18, top: 10),
                  child: SeeMoreCustomWidget(
                    moreSecText: 'الاكثر طلبًا',
                    onPressed: () {
                      Navigator.pushNamed(
                        context,
                        SeeAllProduct.routeName,
                        arguments: state.productlist,
                      );
                    },
                  ),
                ),
              ),
              MostRequestProductItemslist(
                productList: state.productlist, // 👈 الداتا هنا
              ),
            ],
          );
        } else if (state is ProductFaulire) {
          return SliverToBoxAdapter(child: Text(state.errorMessage));
        } else {
          return Skeletonizer.sliver(
            child: SliverMainAxisGroup(
              slivers: [
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 18, top: 10),
                    child: SeeMoreCustomWidget(
                      moreSecText: 'الاكثر طلبًا',
                      onPressed: () {
                        Navigator.pushNamed(context, SeeAllProduct.routeName);
                      },
                    ),
                  ),
                ),
                MostRequestProductItemslist(
                  productList: DummyProduct.dummyProductList,
                ),
              ],
            ),
          );
        }
      },
    );
  }
}
