import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:otlob/core/helpers/build_snack_bar.dart';
import 'package:otlob/core/helpers/dummy_products.dart';
import 'package:otlob/feature/home/presentation/manager/product_cubit/product_cubit.dart';
import 'package:otlob/feature/home/presentation/views/see_all_product.dart';
import 'package:otlob/feature/home/presentation/views/widgets/see_more_widget.dart';
import 'package:otlob/feature/home/presentation/views/widgets/top_rated_product_list.dart';
import 'package:skeletonizer/skeletonizer.dart';
class TopRatedProductsSecBlocBuilder extends StatelessWidget {
  const TopRatedProductsSecBlocBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ProductCubit, ProductState>(
      listener: (context, state) {
        if (state is ProductFaulire) {
          buildErrorSnackBar(
            message: state.errorMessage,
            context: context,
          );
        }

   
      },
      builder: (context, state) {
        if (state is ProductSuccess) {
          return SliverMainAxisGroup(
            slivers: [
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.only(top: 10, bottom: 18),
                  child: SeeMoreCustomWidget(
                    moreSecText: 'الأكثر تقييمًا',
                    onPressed: () {
                      Navigator.pushNamed(
                        context,
                        SeeAllProduct.routeName,
                      );
                    },
                  ),
                ),
              ),
              TopRatedProductList(
                productList: state.productlist, // مهم هنا
              ),
            ],
          );
        } else if (state is ProductFaulire) {
          return SliverToBoxAdapter(
            child: Text(state.errorMessage),
          );
        } else {
          return Skeletonizer.sliver(
            child: SliverMainAxisGroup(
              slivers: [
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 10, bottom: 18),
                    child: SeeMoreCustomWidget(
                      moreSecText: 'الأكثر تقييمًا',
                      onPressed: () {
                        Navigator.pushNamed(
                          context,
                          SeeAllProduct.routeName,
                        );
                      },
                    ),
                  ),
                ),
                TopRatedProductList(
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