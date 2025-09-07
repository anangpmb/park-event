import 'package:park_navigate/generated/assets.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'profile_menu.freezed.dart';

part 'profile_menu.g.dart';

@freezed
abstract class ProfileMenu with _$ProfileMenu {
  const factory ProfileMenu({
    required String icon,
    required String title,
    required bool isLogout,
  }) = _ProfileMenu;

  factory ProfileMenu.fromJson(Map<String, Object?> json) =>
      _$ProfileMenuFromJson(json);

  static List<ProfileMenu> menus = [
    ProfileMenu(icon: Assets.iconProfile, title: "Profil", isLogout: false),
    ProfileMenu(icon: Assets.iconTicket, title: "Tiket Saya", isLogout: false),
    ProfileMenu(icon: Assets.iconLogout, title: "Keluar", isLogout: true),
  ];

  static List<ProfileMenu> menusEO = [
    ProfileMenu(icon: Assets.iconProfile, title: "Profil", isLogout: false),
    ProfileMenu(icon: Assets.iconTicket, title: "Tiket Saya", isLogout: false),
    ProfileMenu(icon: Assets.iconDate, title: "Submit Event", isLogout: false),
    ProfileMenu(icon: Assets.iconLogout, title: "Keluar", isLogout: true),
  ];
}
