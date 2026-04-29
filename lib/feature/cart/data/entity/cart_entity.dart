import 'package:otlob/feature/cart/data/entity/cart_item_entity.dart';
import 'package:otlob/feature/home/domain/entries/product_entitiy.dart';

class CartEntity {
  List<CartItemEntity> itemsList;

  CartEntity({required this.itemsList});

  // add new cartEntity to the list if cartitem not found
  void addItem(CartItemEntity item) {
    itemsList.add(item);
  }
  // remove  cartEntity from the list

  void deleteItem(CartItemEntity item) {
    itemsList.remove(item);
  }

  // check if the product isExits in cart or not
  bool isExits(ProductEntitiy product) {
    for (var item in itemsList) {
      if (item.productEntitiyCartItem == product) {
        return true;
      }
    }
    return false;
  }
  //  if product found we get the cart item if not found we create new cart item

  CartItemEntity getCartItem(ProductEntitiy product) {
    for (var item in itemsList) {
      if (item.productEntitiyCartItem == product) {
        return item;
      }
    }

    return CartItemEntity(productEntitiyCartItem: product, quntity: 1);
  }

  num calTotalPrice() {
    num totalPrice = 0;
    for (var item in itemsList) {
      totalPrice += item.calItemTotalPrice();
    }
    return totalPrice;
  }

  num calTotalPriceWithDelivery() {
    return calTotalPrice() + 12;
  }
}
