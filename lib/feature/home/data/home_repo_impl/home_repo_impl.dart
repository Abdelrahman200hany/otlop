import 'dart:nativewrappers/_internal/vm/lib/developer.dart';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:otlob/core/failure/faulire.dart';
import 'package:otlob/core/services/api_services.dart';
import 'package:otlob/feature/home/data/model/product.dart';
import 'package:otlob/feature/home/domain/entries/product_entitiy.dart';
import 'package:otlob/feature/home/domain/repo/home_repo.dart';

class HomeRepoImpl extends HomeRepo {
  final ApiServices apiServices;

  HomeRepoImpl(this.apiServices);

  @override
  Future<Either<Failure, List<ProductEntitiy>>> getAllProduct() async {
    try {
      Response reponse = await apiServices.get(
        endPoint: 'books/search?page=552&size=552&title=sell',
      );
      // ask ahmed if sell in data return type is right
      Map<String, dynamic> data = reponse.data;
      List<ProductEntitiy> productsList = [];
      // get the pramater name from the map to access the list
      for (var product in data['content']) {
        productsList.add(Product.fromJson(product).toEntity());
      }
      return right(productsList);
    } on DioException catch (e) {
      log('the expetion on HomeRepoImplt is $e');
      return left(ServerFailure.fromDioExpetion(e));
    } catch (e) {
      log('the expetion on HomeRepoImplt is $e');
      return left(ServerFailure('فشل في جلب البيانات'));
    }
  }
}
