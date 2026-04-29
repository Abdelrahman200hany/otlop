import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:otlob/core/consts/consts.dart';
import 'package:otlob/core/utils/app_style.dart';
import 'package:otlob/core/widgets/custom_text_bottom_with_background.dart';
import 'package:otlob/feature/catogry/presentation/views/widgets/model_bottom_sheet_item_selected.dart';
import 'package:otlob/feature/home/presentation/manager/product_cubit/product_cubit.dart';

class BuildModelBottomSheet extends StatefulWidget {
  const BuildModelBottomSheet({super.key});

  @override
  State<BuildModelBottomSheet> createState() => _BuildModelBottomSheetState();
}



class _BuildModelBottomSheetState extends State<BuildModelBottomSheet> {
   int selectedIndex =0 ;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: kHoriztailPadding),
      child: SizedBox(
        width: double.infinity,
        child: Column(
          mainAxisSize: MainAxisSize.min,

          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 36),
            Text(
              'ترتيب حسب :',
              style: AppStyle.styleBold19(
                context,
              ).copyWith(color: Colors.black),
            ),
            SizedBox(height: 24),
            ModelBottomSheetItemSelected(
              onChanged: (index) {
                selectedIndex = index;
              },
            ),
            SizedBox(height: 36),
            CustomTextBottomWithBackground(
              text: 'تصفية',
              ontap: () {
                if (selectedIndex == 1) {
                  context.read<ProductCubit>().sortPriceLowToHigh();
                } else if (selectedIndex == 2) {
                  context.read<ProductCubit>().sortPriceHighToLow();
                } else if (selectedIndex == 3) {
                  context.read<ProductCubit>().sortByRating();
                }
                Navigator.pop(context);
              },
            ),
            SizedBox(height: 36),
          ],
        ),
      ),
    );
  }
}
