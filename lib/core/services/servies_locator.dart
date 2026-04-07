import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:otlob/core/services/api_services.dart';
import 'package:otlob/feature/auth/data/repos/auth_repo_impl.dart';
import 'package:otlob/feature/auth/domain/repo/auth_repo.dart';

// Create a global instance (or use GetIt.instance)
final getIt = GetIt.instance;

void setupServiceLocator() {
  getIt.registerSingleton<ApiServices>(ApiServices(Dio()));
  getIt.registerSingleton<AuthRepo>(AuthRepoImpl(getIt.get<ApiServices>()));
}
