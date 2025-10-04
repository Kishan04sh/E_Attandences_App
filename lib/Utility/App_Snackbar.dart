import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AppSnackbar {
  static void show({
    required String title,
    required String message,
    required SnackbarType type,
  }) {
    Icon icon;
    Color bgColor;

    switch (type) {
      case SnackbarType.success:
        icon = const Icon(Icons.check_circle, color: Colors.white);
        bgColor = Colors.green.withOpacity(0.9);
        break;
      case SnackbarType.error:
        icon = const Icon(Icons.error, color: Colors.white);
        bgColor = Colors.red.withOpacity(0.9);
        break;
      case SnackbarType.info:
        icon = const Icon(Icons.info, color: Colors.white);
        bgColor = Colors.blue.withOpacity(0.9);
        break;
    }

    Get.snackbar(
      title,
      message,
      snackPosition: SnackPosition.TOP,
      backgroundColor: bgColor,
      colorText: Colors.white,
      margin: const EdgeInsets.all(12),
      borderRadius: 12,
      duration: const Duration(seconds: 2),
      icon: icon,
    );
  }
}

enum SnackbarType { success, error, info }


/*

AppSnackbar.show(
title: "Login Successful",
message: "You have logged in as a student.",
type: SnackbarType.success,
);


AppSnackbar.show(
title: "Login Failed",
message: "Invalid username or password.",
type: SnackbarType.error,
);



AppSnackbar.show(
title: "Reminder",
message: "Please verify your email.",
type: SnackbarType.info,
);
*/
