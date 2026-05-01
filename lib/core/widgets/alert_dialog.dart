import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';

class CustomAlertDialog extends StatelessWidget {
  final String? title;
  final String? message;
  final String? confirmText;
  final String? cancelText;
  final VoidCallback? onConfirm;
  final VoidCallback? onCancel;
  final Widget? customContent;
  final Color? confirmButtonColor;
  final Color? cancelButtonColor;
  final Color? titleColor;
  final Color? messageColor;
  final bool showCloseButton;
  final bool barrierDismissible;

  const CustomAlertDialog({
    Key? key,
    this.title,
    this.message,
    this.confirmText,
    this.cancelText,
    this.onConfirm,
    this.onCancel,
    this.customContent,
    this.confirmButtonColor,
    this.cancelButtonColor,
    this.titleColor,
    this.messageColor,
    this.showCloseButton = true,
    this.barrierDismissible = true,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Dialog(insetPadding: EdgeInsets.all(20.r),
        backgroundColor: AppColors.white,
        
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20.r),
        ),
     child: customContent,
    );
  }

  // Helper method to show the dialog
  static Future<T?> show<T>({
  required BuildContext context,
  String? title,
  String? message,
  String? confirmText,
  String? cancelText,
  VoidCallback? onConfirm,
  VoidCallback? onCancel,
  Widget? customContent,
  Color? confirmButtonColor,
  Color? cancelButtonColor,
  Color? titleColor,
  Color? messageColor,
  bool showCloseButton = true,
  bool barrierDismissible = true,
}) {
  return showDialog<T>(
    context: context,
    barrierDismissible: barrierDismissible,
    builder: (_) => CustomAlertDialog(
      title: title,
      message: message,
      confirmText: confirmText,
      cancelText: cancelText,
      onConfirm: onConfirm,
      onCancel: onCancel,
      customContent: customContent,
      confirmButtonColor: confirmButtonColor,
      cancelButtonColor: cancelButtonColor,
      titleColor: titleColor,
      messageColor: messageColor,
      showCloseButton: showCloseButton,
      barrierDismissible: barrierDismissible,
    ),
  );
}

}