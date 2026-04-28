import 'package:otlob/feature/home/domain/entries/product_entitiy.dart';

class CartItemEntity {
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

  num calTotalPrice() {
    return productEntitiyCartItem.foodprice ?? 0 * quntity;
  }
}
