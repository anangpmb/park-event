import 'package:flutter/material.dart';
import 'package:park_navigate/domain/models/event/event.dart';
import 'package:park_navigate/utils/helper/date.dart';
import 'package:park_navigate/utils/res/colors.dart';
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

  Future<String?> showMyEventList(
      BuildContext context,
      Function(Event) onSelect,
      ) {

    return showDialog<String>(
      context: context,
      barrierDismissible: false, // force user to choose
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Pilih Event'),
          content: SizedBox(
            width: double.maxFinite,
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: Event.Events.length,
              itemBuilder: (context, index) {
                final event = Event.Events[index];
                return Column(
                  children: [
                    ListTile(
                      title: Text("${event.title} : ${event.venue}"),
                      subtitle: Text("${DateUtil().setFormatDate(event.date, "dd MMM yyyy")}"),
                      onTap: () {
                        onSelect(event);
                      },
                    ),
                    Divider(color: MyColors.divider, height: 1,)
                  ],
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
