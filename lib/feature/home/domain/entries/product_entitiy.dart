import 'dart:typed_data';

import 'package:equatable/equatable.dart';

class ProductEntitiy  extends Equatable {
  final String? quntity,
      resturantLoge,
      foodTitle,
      foodDescretion,
      resturantphoneNumber,
      resturantLocation,
     
      resturantName;
final  String resturantUrlLocation  ;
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
    this.resturantUrlLocation='https://www.google.com/maps/place/%D9%85%D8%B7%D8%B9%D9%85+%D8%A7%D9%84%D8%B3%D8%AF%D8%A9+%D9%84%D9%84%D9%85%D9%86%D8%AF%D9%8A+%D9%88%D8%A7%D9%84%D9%85%D8%B8%D8%A8%D9%8A%E2%80%AD/@30.0525411,31.1993353,16z/data=!3m1!4b1!4m6!3m5!1s0x145841e1dfc52771:0xbb2e7aef71bad970!8m2!3d30.0525411!4d31.1993353!16s%2Fg%2F11kblwtd8y?entry=ttu&g_ep=EgoyMDI2MDYxNi4wIKXMDSoASAFQAw%3D%3D',
    this.oldPrice,
    this.foodprice,
    this.foodRating,
  });
  
  @override
  // TODO: implement props
  List<Object?> get props => [productId];
}
