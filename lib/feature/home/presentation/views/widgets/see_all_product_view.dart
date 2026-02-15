import 'package:flutter/material.dart';
import 'package:otlob/core/widgets/custom_app_bar.dart';
import 'package:otlob/feature/home/presentation/views/widgets/see_all_product_list.dart';

class SeeAllProductView extends StatelessWidget {
  const SeeAllProductView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'اشهر الماكلوات', wantedIconBack: true),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 30),
        child: CustomScrollView(slivers: [SeeAllProductsList()]),
      ),
    );
  }
}
