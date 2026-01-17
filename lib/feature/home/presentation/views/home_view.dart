import 'package:flutter/material.dart';
import 'package:otlob/feature/home/presentation/views/widgets/home_view_body.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});
  static const routeName = 'Homeview';

  @override
  Widget build(BuildContext context) {
    return const  HomeViewBody();
  }
}
