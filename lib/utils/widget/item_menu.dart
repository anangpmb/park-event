import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:park_navigate/utils/res/colors.dart';
import 'package:flutter_svg/svg.dart';

class ItemMenu extends StatelessWidget {
  final String icon;
  final String title;
  final bool isLogout;
  const ItemMenu({super.key, required this.icon, required this.title, this.isLogout = false});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Row(
        children: [
          SvgPicture.asset(
            icon,
            colorFilter: ColorFilter.mode(isLogout
                ? Color(0xFFFF6B6B)
                : MyColors.icon_profile, BlendMode.srcIn),
            width: 22,
          ),
          SizedBox(width: 16),
          Expanded(
            child: Text(
              title,
              style: TextStyle(
                fontSize: 16,
                color: isLogout
                    ? Color(0xFFFF6B6B)
                    : isDark ? Colors.white : MyColors.text_info,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Icon(
            Icons.arrow_forward_ios,
            color: isLogout
                ? Color(0xFFFF6B6B)
                : isDark ? Colors.white : Colors.grey,
            size: 16,
          ),
        ],
      ),
    );
  }
}
