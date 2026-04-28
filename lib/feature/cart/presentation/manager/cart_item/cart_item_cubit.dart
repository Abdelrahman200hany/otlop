import 'package:bloc/bloc.dart';
import 'package:otlob/feature/cart/data/entity/cart_item_entity.dart';

part 'cart_item_state.dart';

class CartItemCubit extends Cubit<CartItemState> {
  CartItemCubit() : super(CartItemInitial());

  void updateCartItem({required CartItemEntity cartItem}) {
    emit(CartItemUpdated(cartItem));
  }
}
