import 'package:flutter/material.dart';
import 'package:otlob/core/consts/consts.dart';
import 'package:otlob/core/utils/app_style.dart';
import 'package:otlob/core/widgets/custom_text_bottom_with_background.dart';
import 'package:otlob/feature/catogry/presentation/views/widgets/model_bottom_sheet_item_selected.dart';

class BuildModelBottomSheet extends StatelessWidget {
  const BuildModelBottomSheet({super.key});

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
            ModelBottomSheetItemSelected(),
            SizedBox(height: 36),
            CustomTextBottomWithBackground(
              text: 'تصفية',
              ontap: () {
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
