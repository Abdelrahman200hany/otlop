import 'package:flutter/material.dart';
import 'package:otlob/core/consts/consts.dart';
import 'package:otlob/core/widgets/custom_app_bar.dart';
import 'package:otlob/core/widgets/custom_search_bar.dart';

class SearchViewBody extends StatelessWidget {
  const SearchViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(
        title: 'ابحث عن ما تريده',
        wantedIconBack: true,
        wantedNotacationBottomIcon: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: kHoriztailPadding),
        child: Column(children: [SizedBox(height: 18), CustomSearchBar()]),
      ),
    );
  }
}
