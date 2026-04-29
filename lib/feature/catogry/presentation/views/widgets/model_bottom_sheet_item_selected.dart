import 'package:flutter/material.dart';
import 'package:otlob/feature/catogry/presentation/views/widgets/model_bottom_sheet_item.dart';

class ModelBottomSheetItemSelected extends StatefulWidget {
  const ModelBottomSheetItemSelected({super.key, required this.onChanged});
  final ValueChanged<int> onChanged;

  @override
  State<ModelBottomSheetItemSelected> createState() =>
      _ModelBottomSheetItemSelectedState();
}

class _ModelBottomSheetItemSelectedState
    extends State<ModelBottomSheetItemSelected> {
  int currentSelectedIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [
        ModelBottomSheetItem(
          text: 'السعر ( الأقل الي الأعلي )',
          onTap: () {
            currentSelectedIndex = 1;
            widget.onChanged(currentSelectedIndex);
            setState(() {});
          },
          isFiltterd: currentSelectedIndex == 1 ? true : false,
        ),
        SizedBox(height: 12),
        ModelBottomSheetItem(
          text: 'السعر ( الأعلي الي الأقل )',
          onTap: () {
            currentSelectedIndex = 2;
            widget.onChanged(currentSelectedIndex);
            setState(() {});
          },
          isFiltterd: currentSelectedIndex == 2 ? true : false,
        ),
        SizedBox(height: 12),
        ModelBottomSheetItem(
          text: 'الاعلي تقيما',
          onTap: () {
            currentSelectedIndex = 3;
            widget.onChanged(currentSelectedIndex);
            setState(() {});
          },
          isFiltterd: currentSelectedIndex == 3 ? true : false,
        ),
      ],
    );
  }
}
