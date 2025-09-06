import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:park_navigate/utils/res/colors.dart';

class TextLabelDark extends StatelessWidget {
  final String label;
  final String value;

  TextLabelDark({super.key, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: isDark
                  ? Colors.grey.withAlpha(200)
                  : MyColors.grey_dark.withAlpha(200),
            ),
          ),

          Text(
            value,
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(color: isDark ? Colors.white : MyColors.text_dark),
          ),
        ],
      ),
    );
  }
}

class TextLabelLight extends StatelessWidget {
  final String label;
  final String value;

  const TextLabelLight({super.key, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: isDark
                  ? MyColors.primary_dark.withAlpha(125)
                  : MyColors.text_info,
            ),
          ),

          Text(
            value,
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(color: MyColors.primary_dark),
          ),
        ],
      ),
    );
  }
}
