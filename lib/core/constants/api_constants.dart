class ApiConstants {
  static const String baseUrl = "https://portal2.hululksa.com";
  static const String loginEndpoint = "/api/user/login";
  static const String logoutEndpoint = "/api/user/logout";
  static const String registerEndpoint = "/api/user/register";
  static const String sendOtpEndpoint = "/api/user/send-otp";
  static const String verifyOtpEndpoint = "/api/user/verify";
  static const String verifyLoginOtpEndpoint = "/api/user/login/verify-otp";
  static const String resendOtpEndpoint = "/api/user/resend-otp";
  static const String forgetPasswordEndpoint = "/api/user/forget-password";
  static const String verifyResetOtpEndpoint = "/api/user/verify-reset-otp";
  static const String resetPasswordEndpoint = "/api/user/reset-password";
  static const String profileEndpoint = "/api/user/profile";
  static const String updateProfileEndpoint = "/api/user/update-profile";
  static const String createPasswordEndpoint = "/api/user/create-password";
  static const String changePasswordEndpoint = "/api/user/change-password";
  static const String bankAccountEndpoint = "/api/user/bank-account";
  static const String workHoursEndpoint = "/api/user/work-hours";

  static const String tasksEndpoint = "/api/user/tasks";
  static const String createTaskEndpoint = "/api/user/create-task";
  static const String taskManagerClientsEndpoint = "/api/user/task-manager/clients";
  static const String taskManagerTechniciansEndpoint = "/api/user/task-manager/technicians";
  static const String taskManagerTasksEndpoint = "/api/user/task-manager/tasks";
  static const String undertakingsEndPoint = "/api/user/undertakings";
  static const String masterEndPoint = "/api/master";
  static const String attendanceEndpoint = "/api/user/attendance";
}
