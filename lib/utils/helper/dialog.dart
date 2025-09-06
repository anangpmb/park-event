import 'package:flutter/material.dart';
import 'package:park_navigate/utils/res/strings.dart';

class CustomDialog {
  Future<String?> showRoleSelectionDialog(
    BuildContext context,
    Function(String) onSelect,
  ) {
    final roles = [Strings.ROLE_USER, Strings.ROLE_EO]; // or fetch from API

    return showDialog<String>(
      context: context,
      barrierDismissible: false, // force user to choose
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Login sebagai'),
          content: SizedBox(
            width: double.maxFinite,
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: roles.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(roles[index]),
                  onTap: () {
                    onSelect(roles[index]);
                  },
                );
              },
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
          ],
        );
      },
    );
  }
}
