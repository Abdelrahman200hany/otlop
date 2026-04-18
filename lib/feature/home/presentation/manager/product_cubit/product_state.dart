part of 'product_cubit.dart';

sealed class ProductState extends Equatable {
  @override
  List<Object> get props => [];
}

final class ProductInitial extends ProductState {}

final class ProductLoading extends ProductState {}

final class ProductFaulire extends ProductState {
  final String errorMessage;

  ProductFaulire(this.errorMessage);
}

final class ProductSuccess extends ProductState {
  final List<ProductEntitiy> productlist;

  ProductSuccess(this.productlist);
}
