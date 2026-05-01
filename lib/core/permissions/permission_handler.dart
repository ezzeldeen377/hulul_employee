import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart' as ph;
import 'package:hulul_employee/core/widgets/allow_notification_alert.dart';

class PermissionHandler {
  Future<bool> requestPermission(BuildContext context) async {
    // First check if permission is already granted
    if (await isPermissionGranted()) {
      return true;
    }

    // If not granted, show the custom notification dialog
    bool permissionGranted = false;

    await AllowNotificationAlert.show(
      context,
      onAllow: () async {
        // When user enables the toggle, request system permission
        final status = await ph.Permission.notification.request();
        print('Notification permission status: $status');
        if (status.isGranted) {
          print('Notification permission granted');
        } else if (status.isDenied) {
          print('Notification permission denied');
        } else if (status.isPermanentlyDenied) {
          print('Notification permission permanently denied');
          await ph.openAppSettings();
        }
        permissionGranted = status.isGranted;
      },
      onDeny: () {
        permissionGranted = false;
      },
    );

    return permissionGranted;
  }

  Future<bool> isPermissionGranted() async {
    return await ph.Permission.notification.isGranted;
  }

  Future<void> openAppSettings() async {
    await ph.openAppSettings();
  }
}
