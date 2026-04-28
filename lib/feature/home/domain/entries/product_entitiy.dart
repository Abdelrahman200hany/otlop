import 'dart:typed_data';

class ProductEntitiy {
  final String? quntity,
      resturantLoge,
      foodTitle,
      foodDescretion,
      resturantphoneNumber,
      resturantLocation,
      resturantUrlLocation,
      resturantName;

  final num? foodprice, foodRating, oldPrice, productId;
  final Uint8List? foodImage;

  ProductEntitiy({
    this.productId,
    this.quntity,
    this.foodImage,
    this.resturantName,

    this.resturantLoge,
    this.foodTitle,
    this.foodDescretion,
    this.resturantphoneNumber,
    this.resturantLocation,
    this.resturantUrlLocation,
    this.oldPrice,
    this.foodprice,
    this.foodRating,
  });
}
