import 'dart:ffi';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:park_navigate/domain/models/event/event.dart';
import 'package:park_navigate/generated/assets.dart';
import 'package:park_navigate/utils/helper/date.dart';
import 'package:park_navigate/utils/res/colors.dart';
import 'package:flutter_svg/svg.dart';

class EventCardHorizontal extends StatelessWidget {
  final Event event;
  final bool isSelected;
  final VoidCallback onClick;

  EventCardHorizontal({
    Key? key,
    required this.event,
    required this.onClick,
    this.isSelected = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: SizedBox(
        width: 250,
        child: InkWell(
          onTap: onClick,
          child: Container(
            decoration: BoxDecoration(
              color: Theme.of(context).scaffoldBackgroundColor,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: isSelected ? MyColors.blue_light : isDark
                    ? Theme.of(context).colorScheme.primary
                    : Colors.grey.withAlpha(50),
                width: isSelected ? 4 : 1,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20),
                  ),
                  child: Image.network(
                    event.imageUrl,
                    height: 150,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                Padding(
                  padding: EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        DateUtil().setFormatDate(event.date, "dd MMM yyyy"),
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Theme.of(context).colorScheme.tertiary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        event.title,
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: isDark
                              ? Colors.white
                              : Theme.of(context).colorScheme.primary,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      SizedBox(height: 8),
                      Row(
                        children: [
                          SvgPicture.asset(
                            Assets.iconLocation,
                            width: 16,
                            colorFilter: ColorFilter.mode(
                              isDark ? Colors.white : MyColors.grey,
                              BlendMode.srcIn,
                            ),
                          ),
                          SizedBox(width: 4),
                          Expanded(child: Text(event.venue)),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
