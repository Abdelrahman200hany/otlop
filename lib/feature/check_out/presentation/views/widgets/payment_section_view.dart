import 'package:flutter/material.dart';
import 'package:otlob/core/utils/app_style.dart';
import 'package:otlob/core/widgets/custom_text_form_feild.dart';
import 'package:otlob/feature/check_out/presentation/views/widgets/paymet_visa_option_list.dart';

class PaymentSectionView extends StatelessWidget {
  const PaymentSectionView({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'أختار طريقه الدفع المناسبه :',
              style: AppStyle.styleBold13(
                context,
              ).copyWith(color: Colors.black),
            ),
            SizedBox(height: 14),
            Text(
              'من فضلك اختر طريقه الدفع المناسبه لك.',
              style: AppStyle.styleSRegular13(context),
            ),
            SizedBox(height: 14),
            PaymentVisaOptionsList(),
            SizedBox(height: 14),
            CustomTextFormFeild(
              hint: 'اسم حامل البطاقه',
              textInputType: TextInputType.name,
            ),
            SizedBox(height: 14),
            CustomTextFormFeild(
              hint: 'رقم البطاقة',
              textInputType: TextInputType.number,
            ),
            SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: CustomTextFormFeild(
                    hint: 'تاريخ الصلاحيه',
                    textInputType: TextInputType.number,
                  ),
                ),

                SizedBox(width: 14),
                Expanded(
                  child: CustomTextFormFeild(
                    hint: 'CVV',
                    textInputType: TextInputType.number,
                  ),
                ),
              ],
            ),
                   SizedBox(height: 14),
                   Row(
                    children: [
                    ],
                   )
          ],
        ),
      ),
    );
  }
}
