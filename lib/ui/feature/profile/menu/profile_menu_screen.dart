import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:park_navigate/domain/models/profile_menu.dart';
import 'package:park_navigate/domain/models/user/user.dart';
import 'package:park_navigate/generated/assets.dart';
import 'package:park_navigate/routing/routes.dart';
import 'package:park_navigate/routing/session_cubit.dart';
import 'package:park_navigate/ui/feature/profile/menu/component/profile_header.dart';
import 'package:park_navigate/ui/feature/profile/menu/component/profile_menu_item.dart';
import 'package:park_navigate/utils/res/colors.dart';
import 'package:park_navigate/utils/res/strings.dart';
import 'package:park_navigate/utils/widget/item_menu.dart';
import 'package:go_router/go_router.dart';

class ProfileMenuScreen extends StatelessWidget {
  const ProfileMenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final session = context.read<SessionCubit>();
    final menus = session.state == Strings.ROLE_USER ? ProfileMenu.menus : ProfileMenu.menusEO;
    final user = User(id: 1, name: "John Doe", email: "john.doe@gmail.com", photo: Assets.imgPhotoProfile, phone: "+62 857374234", gender: "Laki-laki");
    return Scaffold(
      body: Column(
        children: [
          ProfileHeader(user: user),
          Padding(
            padding: const EdgeInsets.only(top: 32.0, left: 16, right: 16),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: MyColors.grey.withAlpha(50), width: 1)
              ),
              child: Column(
                children: [
                  ItemMenu(icon: Assets.iconEmail, title: "johndoe@example.com"),
                  Divider(color: MyColors.grey.withAlpha(50), height: 1,
                  indent: 16,
                  endIndent: 16,),
                  ItemMenu(icon: Assets.iconTelephone, title: "+62 8578934342")
                ],
              ),
            ),
          ),
          ListView.builder(
            shrinkWrap: true,
            itemCount: menus.length,
            itemBuilder: (context, index) {
              return ProfileMenuItem(item: menus[index], onTap: (menu) async {
                if (menus[index].title == "Profil"){
                  context.push(Routes.profileEdit, extra: user);
                }else if (menus[index].title == "Tiket Saya"){
                  context.push(Routes.profileTicket);
                }else if (menus[index].title == "Submit Event"){
                  context.push(Routes.addEvent);
                }else if(menus[index].title == "Keluar"){
                  await session.clearSession();
                  context.go(Routes.login);
                }
              });
            },
          ),
        ],
      ),
    );
  }
}
