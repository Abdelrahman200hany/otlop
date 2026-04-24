import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:otlob/feature/home/domain/entries/product_entitiy.dart';
import 'package:otlob/feature/home/domain/repo/home_repo.dart';

part 'product_state.dart';

class ProductCubit extends Cubit<ProductState> {
  ProductCubit(this.homeRepo) : super(ProductInitial());

  final HomeRepo homeRepo;

  Future<void> getAllProdcuts() async {
    emit(ProductLoading());
    var result = await homeRepo.getAllProduct();
    result.fold((failure) => emit(ProductFaulire(failure.errormessage)), (
      prodcuts,
    ) {
      emit((ProductSuccess(prodcuts)));
    });
  }
}
