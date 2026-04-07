import 'package:dartz/dartz.dart';
import 'package:otlob/core/failure/faulire.dart';
import 'package:otlob/feature/auth/domain/entity/user_entity.dart';

abstract class AuthRepo {
  Future<Either<Failure, void>> signupWithEmailAndPassword({
    required UserEntity userEntity,
  });

  Future<Either<Failure, String>> signInWithEmailAndPassword({
    required String email,
    required String password,
  });

  Future<Either<Failure, void>> validateEmail({required String otp});
}
