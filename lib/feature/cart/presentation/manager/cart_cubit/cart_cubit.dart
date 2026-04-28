import 'package:bloc/bloc.dart';

import 'package:otlob/feature/cart/data/entity/cart_entity.dart';
import 'package:otlob/feature/cart/data/entity/cart_item_entity.dart';
import 'package:otlob/feature/home/domain/entries/product_entitiy.dart';

part 'cart_state.dart';

class CartCubit extends Cubit<CartState> {
  CartCubit() : super(CartInitial());
  // this list must be local stroage
  CartEntity cartEntityList = CartEntity(itemsList: []);

  void addToCart(ProductEntitiy product) {
    bool isExits = cartEntityList.isExits(product);

    CartItemEntity cartItem = cartEntityList.getCartItem(product);

    if (isExits) {
      cartItem.incrementquntity();
    } else {
      cartEntityList.addItem(cartItem);
    }
    emit(CartAdded());
  }

  void deleteFromCart(CartItemEntity item) {
    cartEntityList.deleteItem(item);
    emit(CartDeleted());
  }
}
