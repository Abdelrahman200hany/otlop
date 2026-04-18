import 'package:dartz/dartz.dart';
import 'package:otlob/core/failure/faulire.dart';
import 'package:otlob/feature/home/domain/entries/product_entitiy.dart';

abstract class HomeRepo {
  Future<Either<Failure, List<ProductEntitiy>>> getAllProduct();
}
