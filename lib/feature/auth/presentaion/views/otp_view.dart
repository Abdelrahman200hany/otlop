import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:otlob/core/services/servies_locator.dart';
import 'package:otlob/feature/auth/domain/repo/auth_repo.dart';
import 'package:otlob/feature/auth/presentaion/manager/cubits/validate_email/validate_email_cubit.dart';
import 'package:otlob/feature/auth/presentaion/views/widgets/otp_view_body_bloc_builder.dart';

class OtpView extends StatelessWidget {
  const OtpView({super.key});
  static const String routeName = 'OtpView';
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ValidateEmailCubit(getIt.get<AuthRepo>()),
      child: const OtpViewBodyBlocBuilder(),
    );
  }
}
