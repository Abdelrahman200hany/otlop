import 'package:flutter/material.dart';
import 'package:otlob/feature/main_view/presentaion/views/widgets/main_view_bloc_listener.dart';

class MainView extends StatelessWidget {
  const MainView({super.key});

  static const routeName = 'MainVeiw';

  @override
  Widget build(BuildContext context) {
    return const MainViewBlocListener();
  }
}
