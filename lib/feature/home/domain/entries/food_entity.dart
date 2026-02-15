import 'package:otlob/core/utils/assets.dart';

class FoodEntity {
  final String image;

  FoodEntity({required this.image});

  static List<FoodEntity> images = [
    FoodEntity(image: Assets.imagePasta),
    FoodEntity(image: Assets.imagePazzi),
    FoodEntity(image: Assets.imagePastared),
    FoodEntity(image: Assets.imageMeat),

    FoodEntity(image: Assets.imageFish2),
    FoodEntity(image: Assets.imagePasta),
    FoodEntity(image: Assets.imagePazzi),
    FoodEntity(image: Assets.imagePastared),
    FoodEntity(image: Assets.imageMeat),

    FoodEntity(image: Assets.imageFish2),
  ];
}
