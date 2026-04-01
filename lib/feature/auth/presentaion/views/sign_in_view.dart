import 'package:flutter/material.dart';
import 'package:otlob/feature/auth/presentaion/views/widgets/sign_in_view_body.dart.dart';

class SignInView extends StatelessWidget {
  const SignInView({super.key});
  static const String routeName = 'SignInView';

  @override
  Widget build(BuildContext context) {
    return SignInViewBody();
  }
}
