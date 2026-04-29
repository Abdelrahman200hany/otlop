import 'dart:typed_data';

import 'package:equatable/equatable.dart';

class ProductEntitiy  extends Equatable {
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
  
  @override
  // TODO: implement props
  List<Object?> get props => [productId];
}
