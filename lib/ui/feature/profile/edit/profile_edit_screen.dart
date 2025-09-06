import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:park_navigate/config/core/base_state.dart';
import 'package:park_navigate/domain/models/user/user.dart';
import 'package:park_navigate/ui/feature/profile/edit/profile_edit_state.dart';
import 'package:park_navigate/ui/feature/profile/edit/profile_edit_view_model.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

import '../../../../generated/assets.dart';
import '../../../../utils/res/colors.dart';

class ProfileEditScreen extends StatelessWidget {
  final User user;

  const ProfileEditScreen({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final _nameController = TextEditingController(text: user.name);
    final _emailController = TextEditingController(text: user.email ?? "");
    final _phoneController = TextEditingController(text: user.phone);
    final viewModel = context.read<ProfileEditViewModel>();
    viewModel.setGender(user.gender);

    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            Positioned.fill(
              top: 68,
              left: 0,
              right: 0,
              bottom: 16,
              child: Column(
                spacing: 16,
                children: [
                  Stack(
                    fit: StackFit.loose,
                    children: [
                      _buildAvatar(user),
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: Container(
                          width: 34,
                          height: 34,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: isDark ? MyColors.primary : MyColors.blue_light,
                          ),
                          child: SvgPicture.asset(
                            Assets.iconCamera,
                            width: 20,
                            fit: BoxFit.scaleDown,
                          ),
                        ),
                      ),
                    ],
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Column(
                        spacing: 16,
                        children: [
                          TextField(
                            controller: _nameController,
                            decoration: InputDecoration(
                              enabledBorder: OutlineInputBorder(
                                borderSide: BorderSide(
                                  color: MyColors.grey.withAlpha(100),
                                  width: 1,
                                ),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              prefixIcon: SvgPicture.asset(
                                Assets.iconProfile,
                                width: 24,
                                height: 24,
                                fit: BoxFit.scaleDown,
                                colorFilter: ColorFilter.mode(
                                  isDark ? Colors.white : MyColors.yellow,
                                  BlendMode.srcIn,
                                ),
                              ),
                              border: OutlineInputBorder(
                                borderSide: BorderSide(
                                  color: MyColors.grey.withAlpha(100),
                                  width: 1,
                                ),
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                          ),
                          BlocBuilder<ProfileEditViewModel, BaseState>(
                            builder: (context, state) {
                              if (state is BaseSuccess) {
                                final stateSucess =
                                    state as BaseSuccess<ProfileEditState>;
                                return Container(
                                  width: double.infinity,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(16),
                                    border: Border.all(
                                      color: MyColors.grey.withAlpha(100),
                                      width: 1,
                                    ),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 16.0,
                                    ),
                                    child: Row(
                                      spacing: 16,
                                      children: [
                                        SvgPicture.asset(
                                          Assets.iconGender,
                                          width: 24,
                                          height: 24,
                                            colorFilter: ColorFilter.mode(
                                              isDark ? Colors.white : MyColors.yellow,
                                              BlendMode.srcIn,
                                            )
                                        ),
                                        Expanded(
                                          flex: 1,
                                          child: DropdownButton(
                                            padding: EdgeInsets.symmetric(
                                              vertical: 4,
                                            ),
                                            isExpanded: true,
                                            value:
                                                stateSucess.data.selectedGender,
                                            onChanged: (newValue) {
                                              viewModel.setGender(newValue);
                                            },
                                            items: state.data.genders.map((
                                              gender,
                                            ) {
                                              return DropdownMenuItem(
                                                value: gender,
                                                child: Text(
                                                  gender,
                                                  style: Theme.of(
                                                    context,
                                                  ).textTheme.bodyLarge,
                                                ),
                                              );
                                            }).toList(),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              }
                              return Container();
                            },
                          ),

                          TextField(
                            controller: _emailController,
                            decoration: InputDecoration(
                              enabledBorder: OutlineInputBorder(
                                borderSide: BorderSide(
                                  color: MyColors.grey.withAlpha(100),
                                  width: 1,
                                ),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              prefixIcon: SvgPicture.asset(
                                Assets.iconEmail,
                                width: 24,
                                height: 24,
                                fit: BoxFit.scaleDown,
                                colorFilter: ColorFilter.mode(
                                  isDark ? Colors.white : MyColors.yellow,
                                  BlendMode.srcIn,
                                ),
                              ),
                              border: OutlineInputBorder(
                                borderSide: BorderSide(
                                  color: MyColors.grey.withAlpha(100),
                                  width: 1,
                                ),
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                          ),
                          TextField(
                            controller: _phoneController,
                            decoration: InputDecoration(
                              enabledBorder: OutlineInputBorder(
                                borderSide: BorderSide(
                                  color: MyColors.grey.withAlpha(100),
                                  width: 1,
                                ),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              prefixIcon: SvgPicture.asset(
                                Assets.iconTelephone,
                                width: 24,
                                height: 24,
                                fit: BoxFit.scaleDown,
                                colorFilter: ColorFilter.mode(
                                  isDark ? Colors.white : MyColors.primary,
                                  BlendMode.srcIn,
                                ),
                              ),
                              border: OutlineInputBorder(
                                borderSide: BorderSide(
                                  color: MyColors.grey.withAlpha(100),
                                  width: 1,
                                ),
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  SizedBox(
                    width: MediaQuery.of(context).size.width - 32,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: () async {
                        context.pop();
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: isDark ? MyColors.primary : MyColors.blue_light,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Text(
                        'Simpan Perubahan',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            Positioned(
              top: 40,
              left: 18,
              child: GestureDetector(
                onTap: () {
                  context.pop();
                },
                child: Icon(Icons.arrow_back),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAvatar(User user) {
    return Container(
      width: 120,
      height: 120,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Color(0xFFFF91A4),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(40),
        child: Container(
          decoration: BoxDecoration(),
          child: Center(child: Image.asset(user.photo!)),
        ),
      ),
    );
  }
}
