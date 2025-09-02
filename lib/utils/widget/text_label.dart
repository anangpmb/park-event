import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_mvvm/utils/res/colors.dart';

class TextLabel extends StatelessWidget {
  final String label;
  final String value;

  TextLabel({super.key, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: MyColors.text_info,
                ),
          ),

          Text(
            value,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(),
          )
        ],
      ),
    );
  }
}
