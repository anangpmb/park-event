import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:park_navigate/domain/models/user/user.dart';
import 'package:park_navigate/generated/assets.dart';
import 'package:park_navigate/utils/res/colors.dart';
import 'package:flutter_svg/svg.dart';

class ProfileHeader extends StatelessWidget {
  final User user;

  const ProfileHeader({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        color: isDark ? MyColors.primary : MyColors.banner_background_light,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(30),
          bottomRight: Radius.circular(30),
        ),
      ),
      height: 200,
      child: Stack(
        children: [
          Positioned(
            bottom: 0,
            top: 0,
            right: 0,
            child: SvgPicture.asset(
              width: 200,
              Assets.imgHomeBanner,
              fit: BoxFit.contain,
              colorFilter: ColorFilter.mode(Theme.of(context)
                  .colorScheme
                  .secondary
                  .withAlpha(255), BlendMode.srcIn),
            ),
          ),

          Positioned(
            bottom: 0,
            left: 0,
            child: ClipRRect(
              borderRadius: BorderRadius.only(bottomLeft: Radius.circular(30)),
              child: SvgPicture.asset(
                width: 40,
                Assets.imgBannerCloud,
                fit: BoxFit.contain,
                colorFilter: ColorFilter.mode( isDark ? Theme.of(context)
                    .colorScheme
                    .secondary
                    .withAlpha(255) : MyColors.orange, BlendMode.srcIn),
              ),
            ),
          ),
          Positioned(
            top: 0,
            bottom: 0,
            left: 26,
            right: 26,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                _buildAvatar(user),
                SizedBox(width: 16,),
                Expanded(child: _buildUserInfo(user)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAvatar(User user) {
    return Container(
      width: 80,
      height: 80,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Color(0xFFFF91A4),
        border: Border.all(color: MyColors.grey, width: 3)
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(40),
        child: Container(
          decoration: BoxDecoration(

          ),
          child: Center(child: Image.asset(user.photo!)),
        ),
      ),
    );
  }

  Widget _buildUserInfo(User user) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          user.name,
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: Colors.grey.withAlpha(100),
            borderRadius: BorderRadius.circular(50),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4),
            child: Text(
              user.gender ?? "Laki-laki",
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
