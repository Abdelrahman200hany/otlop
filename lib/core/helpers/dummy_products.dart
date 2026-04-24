import 'package:otlob/core/utils/assets.dart';
import 'package:otlob/feature/home/domain/entries/product_entitiy.dart';

class DummyProduct {
  static final ProductEntitiy product1 = ProductEntitiy(
    foodImage: "https://example.com/food1.jpg",
    resturantLoge: Assets.imageResturant,
    foodTitle: "Burger",
    foodDescretion: "Delicious beef burger with cheese",
    resturantphoneNumber: "01012345678",
    resturantLocation: "Cairo",
    resturantUrlLocation: "",
    foodprice: 120,
    foodRating: 4.5,
  );

  static List<ProductEntitiy> get dummyProductList =>
      List.generate(4, (index) => product1);
}
