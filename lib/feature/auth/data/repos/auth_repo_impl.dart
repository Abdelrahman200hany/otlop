import 'dart:developer';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:otlob/core/consts/consts.dart';
import 'package:otlob/core/failure/faulire.dart';
import 'package:otlob/core/services/api_services.dart';
import 'package:otlob/core/services/shared_preferense_singleton.dart';
import 'package:otlob/feature/auth/data/model/user_model.dart';
import 'package:otlob/feature/auth/domain/entity/user_entity.dart';
import 'package:otlob/feature/auth/domain/repo/auth_repo.dart';

class AuthRepoImpl implements AuthRepo {
  final ApiServices apiServices;

  AuthRepoImpl(this.apiServices);

  @override
  Future<Either<Failure, void>> signupWithEmailAndPassword({
    required UserEntity userEntity,
  }) async {
    try {
      Map<String, dynamic> userData = UserModel.fromEntity(userEntity).toMap();
      await apiServices.post(
        endPoint: 'auth/register',
        data: userData,
        token: null,
      );
      return Right(null);
    } on DioException catch (e) {
      log(
        'the error occurred in signupWithEmailAndPassword in AuthRepoImpl: $e',
      );
      return Left(ServerFailure.fromDioExpetion(e));
    } catch (e) {
      log(
        'the error occurred in signupWithEmailAndPassword in AuthRepoImpl: $e',
      );
      return Left(ServerFailure('استغرق في مشكلة، حاول مرة أخرى لاحقًا!'));
    }
  }

  @override
  Future<Either<Failure, String>> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      var response = await apiServices.post(
        endPoint: 'auth/authenticate',
        data: {'email': email, 'password': password},
        token: null,
      );
      String token = response.data['token'] as String;
      Prefs.setString(kToken, token);
      return Right(token);
    } on DioException catch (e) {
      log(
        'the error occurred in signInWithEmailAndPassword in AuthRepoImpl: $e',
      );
      return Left(ServerFailure.fromDioExpetion(e));
    } catch (e) {
      log(
        'the error occurred in signInWithEmailAndPassword in AuthRepoImpl: $e',
      );
      return Left(ServerFailure('استغرق في مشكلة، حاول مرة أخرى لاحقًا!'));
    }
  }

  @override
  Future<Either<Failure, void>> validateEmail({required String otp}) async {
    try {
      var resonse = await apiServices.get(
        endPoint: 'auth/activate-account?token=$otp',
      );

      return right(null);
    } on DioException catch (e) {
      log(
        'the error occurred in signInWithEmailAndPassword in AuthRepoImpl: $e',
      );
      return Left(ServerFailure.fromDioExpetion(e));
    } catch (e) {
      log(
        'the error occurred in signInWithEmailAndPassword in AuthRepoImpl: $e',
      );
      return Left(ServerFailure('استغرق في مشكلة، حاول مرة أخرى لاحقًا!'));
    }
  }
}
