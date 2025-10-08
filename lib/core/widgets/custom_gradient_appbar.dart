import 'dart:io';

import 'package:aad_oauth/aad_oauth.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:winclub/constants/datasetting.dart';
import 'package:winclub/data/sharedpref/constants/preferences.dart';
import 'package:winclub/utils/function/function_utils.dart';
import 'package:winclub/utils/routes/routes.dart';

class CustomGradientAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  final String? label;
  final String? selectedGroup;
  final double height;
  final List<String>? groupcodes;
  final Function onAddPressed;
  const CustomGradientAppBar(
      {Key? key,
      required this.label,
      this.height = kToolbarHeight,
      this.selectedGroup,
      required this.onAddPressed,
      this.groupcodes})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
          left: 16,
          right: 16,
          top:
              Platform.isIOS ? preferredSize.height : preferredSize.height - 10,
          bottom: 10),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFFFBC02D), Color(0xFFFF9800)],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              InkWell(
                onTap: () {
                  showGroupSelector(
                    context,
                    groups: groupcodes,
                    selectedGroup: selectedGroup ?? '',
                    onGroupSelected: (group) {
                      onAddPressed(group);
                    },
                  );
                },
                child: CircleAvatar(
                  radius: 20,
                  backgroundColor: Colors.orange.shade200,
                  child: const Icon(Icons.group, color: Colors.black),
                ),
              ),
              const SizedBox(width: 6),
              Text(
                '${selectedGroup ?? ''}',
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ],
          ),
          Align(
            alignment: Alignment.center,
            child: Text(
              '${FunctionUtils().formatUserName(label)}',
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.w900,
                fontSize: 20,
                letterSpacing: 1,
              ),
            ),
          ),
          _buildLogoutButton(context),
        ],
      ),
    );
  }

  void logout() async {
    final AadOAuth oauth = AadOAuth(DataSetting.config!);
    await oauth.logout();
  }

  Widget _buildLogoutButton(BuildContext context) {
    return IconButton(
      onPressed: () {
        logout();
        DataSetting.accessToken = '';
        SharedPreferences.getInstance().then((preference) {
          preference.setString(Preferences.auth_token, '');
          Navigator.of(context).pushReplacementNamed(Routes.login);
        });
      },
      icon: Icon(
        size: 30,
        color: Colors.blue,
        Icons.power_settings_new,
      ),
    );
  }

  void showGroupSelector(
    BuildContext context, {
    required List<String>? groups,
    required String selectedGroup,
    required Function(String) onGroupSelected,
  }) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return FractionallySizedBox(
          heightFactor: 0.5,
          child: Column(
            children: [
              const SizedBox(height: 16),
              const Text(
                'Choose Group',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              Expanded(
                child: groups != null && groups.isNotEmpty
                    ? ListView.builder(
                        itemCount: groups.length,
                        itemBuilder: (context, index) {
                          final group = groups[index];
                          final isSelected = group == selectedGroup;
                          return ListTile(
                            title: Text(group),
                            trailing: isSelected
                                ? const Icon(Icons.check_circle,
                                    color: Colors.green)
                                : const Icon(Icons.radio_button_unchecked),
                            onTap: () {
                              Navigator.pop(context);
                              onGroupSelected(group);
                            },
                          );
                        },
                      )
                    : ListTile(),
              )
            ],
          ),
        );
      },
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(height);
}
