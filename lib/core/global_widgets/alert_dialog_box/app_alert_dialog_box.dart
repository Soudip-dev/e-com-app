import 'package:e_commerce_app/core/utils/app_specer.dart';
import 'package:flutter/material.dart';

class AppAlertDialogBox {
  static Future<void> showMyDialog({
    required BuildContext context,
    required String title,
    required String content,
    Widget? textField,
    Widget? normalText,
    required Function() onTab,
  }) async {
    return showDialog<void>(
      context: context,
      barrierDismissible: false, // user must tap button!
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(title),
          content: SingleChildScrollView(
            child: ListBody(
              children: <Widget>[
                textField!,
                AppSpecer.hightSpecer(),
                normalText!,
              ],
            ),
          ),
          actions: <Widget>[
            TextButton(
              onPressed: onTab,
              child: const Text('Approve'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('cancel'),
            ),
          ],
        );
      },
    );
  }

}