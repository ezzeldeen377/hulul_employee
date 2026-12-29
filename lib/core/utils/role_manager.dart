import 'package:hulul_employee/features/auth/data/models/login_response.dart';

class RoleManager {
  // Modules
  static const String accounting = 'accounting';
  static const String website = 'website';
  static const String hr = 'hr';
  static const String inventory = 'inventory';
  static const String customerService = 'customer_service';
  static const String operationsManagement = 'operations_management';
  static const String marketing = 'marketing';
  static const String systemSettings = 'system_settings';
  static const String sales = 'sales';

  // Account Types (Roles)
  static const String typeManager = 'manager';
  static const String typeSupervisor = 'supervisor';
  static const String typeEmployee = 'employee';
  static const String typeTechnician = 'technician';

  /// Check if the user is a manager or supervisor (management access)
  static bool isManagement(UserData? user) {
    if (user == null || user.accountType == null) return false;
    final type = user.accountType!.trim().toLowerCase();
    return type == typeManager || type == typeSupervisor;
  }

  /// Check if the user is an employee or technician (worker access)
  static bool isWorker(UserData? user) {
    if (user == null || user.accountType == null) return false;
    final type = user.accountType!.trim().toLowerCase();
    return type == typeEmployee || type == typeTechnician;
  }

  static bool isOperationsManagement(UserData? user) {
    return user?.module?.toLowerCase() == operationsManagement;
  }

  static bool canAddTask(UserData? user) {
    // Only management roles (manager/supervisor) can add/assign tasks
    return isManagement(user);
  }
}
