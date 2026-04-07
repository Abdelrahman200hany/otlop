import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:otlob/core/services/servies_locator.dart';
import 'package:otlob/feature/auth/domain/repo/auth_repo.dart';
import 'package:otlob/feature/auth/presentaion/manager/cubits/sign_in_cubit/sign_in_cubit_cubit.dart';
import 'package:otlob/feature/auth/presentaion/views/widgets/sign_in_view_body_builder.dart';

class SignInView extends StatelessWidget {
  const SignInView({super.key});
  static const String routeName = 'SignInView';

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SignInCubit(getIt.get<AuthRepo>()),
      child: const SignInViewBodyBuilder(),
    );
  }
}
