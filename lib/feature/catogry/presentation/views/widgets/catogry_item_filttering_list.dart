import 'package:flutter/material.dart';

import 'package:otlob/feature/catogry/presentation/views/widgets/catogry_item_filttering.dart';

class CatogryItemFiltteringList extends StatelessWidget {
  const CatogryItemFiltteringList({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 124,

      child: ListView.builder(
        physics: BouncingScrollPhysics(),
        scrollDirection: Axis.horizontal,
        itemCount: 6,

        itemBuilder: (context, index) => Padding(
          padding: EdgeInsets.only(left: 10),
          child: CatogryItemFilttering(),
        ),
      ),
    );
  }
}
