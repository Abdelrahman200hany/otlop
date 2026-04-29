import 'package:equatable/equatable.dart';
import 'package:otlob/feature/home/domain/entries/product_entitiy.dart';

// ignore: must_be_immutable
class CartItemEntity extends Equatable {
  final ProductEntitiy productEntitiyCartItem;
  int quntity;

  CartItemEntity({required this.productEntitiyCartItem, this.quntity = 0});

  void incrementquntity() {
    quntity++;
  }

  void decrementquntity() {
    if (quntity > 0) {
      quntity--;
    }
  }

  num calItemTotalPrice() {
    return productEntitiyCartItem.foodprice! * quntity;
  }


  @override
  List<Object?> get props => [productEntitiyCartItem];
}
