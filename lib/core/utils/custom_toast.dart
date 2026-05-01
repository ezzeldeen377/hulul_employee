import 'package:fluttertoast/fluttertoast.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';

class CustomToast {
  static void showSuccess(String message) {
    Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      backgroundColor: AppColors.green,
      textColor: AppColors.white,
      fontSize: 16.0,
    );
  }

  static void showFailure(String message) {
    Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      backgroundColor: AppColors.lateTasksColor,
      textColor: AppColors.white,
      fontSize: 16.0,
    );
  }

  static void showInfo(String message) {
    Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      backgroundColor: AppColors.blue,
      textColor: AppColors.white,
      fontSize: 16.0,
    );
  }
}
