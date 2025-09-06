import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:park_navigate/domain/models/event/event.dart';
import 'package:park_navigate/domain/models/ticket/ticket.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../../generated/assets.dart';
import '../../../../../utils/res/colors.dart';

class TicketBenefit extends StatelessWidget {
  final String benefit;

  const TicketBenefit({super.key, required this.benefit});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SvgPicture.asset(
          Assets.iconChevronRight,
          width: 24,
          colorFilter: ColorFilter.mode(
            isDark ? Colors.white : MyColors.primary_dark,
            BlendMode.srcIn,
          ),
        ),
        Expanded(
          child: Text(
            benefit,
            style: TextStyle(
              fontSize: 15,
              color: isDark ? Colors.white : MyColors.primary_dark,
              height: 1.4,
            ),
          ),
        ),
      ],
    );
  }
}
