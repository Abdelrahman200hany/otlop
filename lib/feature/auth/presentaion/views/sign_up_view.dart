import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:otlob/core/services/servies_locator.dart';
import 'package:otlob/feature/auth/domain/repo/auth_repo.dart';
import 'package:otlob/feature/auth/presentaion/manager/cubits/sign_up_cubit/sign_up_cubit_cubit.dart';
import 'package:otlob/feature/auth/presentaion/views/widgets/sign_up_view_body_builder.dart';

class SignUPView extends StatelessWidget {
  const SignUPView({super.key});
  static const String routeName = 'SignUPView';

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SignUpCubit(getIt.get<AuthRepo>()),
      child: const SignUpViewBodyBuilder(),
    );
  }
}
