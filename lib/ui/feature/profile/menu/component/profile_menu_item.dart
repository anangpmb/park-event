import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:park_navigate/domain/models/profile_menu.dart';
import 'package:park_navigate/utils/res/colors.dart';
import 'package:park_navigate/utils/widget/item_menu.dart';
import 'package:flutter_svg/svg.dart';

class ProfileMenuItem extends StatelessWidget {
  final ProfileMenu item;
  final Function(ProfileMenu) onTap;

  const ProfileMenuItem({super.key, required this.item, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(left: 16, bottom: 8, right: 16, top: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: MyColors.grey.withAlpha(50), width: 1),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            onTap(item);
          },
          borderRadius: BorderRadius.circular(16),
          child: ItemMenu(
            icon: item.icon,
            title: item.title,
            isLogout: item.isLogout,
          ),
        ),
      ),
    );
  }
}
