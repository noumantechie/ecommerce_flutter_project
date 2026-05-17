// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutterproject/utils/constants/colors.dart';
import 'package:flutterproject/utils/helpers/helper_functions.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class ALoaders {
  static BuildContext? get _context => Get.context;

  static void hideSnackBar() {
    final context = _context;
    if (context == null) return;
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
  }

  static void _showSafeSnackBar({
    required String title,
    required String message,
    required Color backgroundColor,
    IconData? icon,
  }) {
    final context = _context;
    if (context == null) {
      debugPrint('$title: $message');
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: backgroundColor,
        duration: const Duration(seconds: 3),
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.all(20),
        content: Row(
          children: [
            if (icon != null) ...[
              Icon(icon, color: AColors.white),
              const SizedBox(width: 10),
            ],
            Expanded(
              child: Text(
                '$title\n$message',
                style: const TextStyle(color: AColors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }

  static customToast({required message}) {
    final context = _context;
    if (context == null) {
      debugPrint(message.toString());
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        elevation: 0,
        duration: const Duration(seconds: 3),
        backgroundColor: Colors.transparent,
        content: Container(
          padding: const EdgeInsets.all(12.0),
          margin: const EdgeInsets.symmetric(horizontal: 30),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30),
            color: AHelperFunctions.isDarkMode(context)
                ? AColors.darkGrey.withOpacity(0.9)
                : AColors.grey.withOpacity(0.9),
          ),
          child: Center(
            child: Text(
              message,
              style: Theme.of(context).textTheme.labelLarge,
            ),
          ),
        ),
      ),
    );
  }

  static errorSnackBar({required title, message = ''}) {
    _showSafeSnackBar(
      title: title.toString(),
      message: message.toString(),
      backgroundColor: Colors.red.shade600,
      icon: Iconsax.warning_2,
    );
  }

  static warningSnackBar({required title, message = ''}) {
    _showSafeSnackBar(
      title: title.toString(),
      message: message.toString(),
      backgroundColor: Colors.orange,
      icon: Iconsax.warning_2,
    );
  }

  static successSnackBar({required title, message = ''}) {
    _showSafeSnackBar(
      title: title.toString(),
      message: message.toString(),
      backgroundColor: AColors.primary,
      icon: Iconsax.check,
    );
  }
}
