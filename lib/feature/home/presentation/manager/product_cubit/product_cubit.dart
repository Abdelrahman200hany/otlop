import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:otlob/feature/home/domain/entries/product_entitiy.dart';

part 'product_state.dart';

class ProductCubit extends Cubit<ProductState> {
  ProductCubit() : super(ProductInitial());
}
