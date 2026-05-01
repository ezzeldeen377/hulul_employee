import 'package:hulul_employee/features/auth/data/models/base_response.dart';

class LoginResponse extends BaseResponse {
  final UserData? user;
  final String? token;
  final bool requiresOtp;

  LoginResponse({
    required super.status,
    required super.message,
    this.user,
    this.token,
    this.requiresOtp = false,
  });

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    return LoginResponse(
      status: json['status'] ?? json['success'] ?? false,
      message: json['message'] ?? '',
      user: json['data'] != null ? UserData.fromJson(json['data']) : null,
      token: json['token'],
      requiresOtp: json['requires_otp'] ?? false,
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      ...super.toJson(),
      if (user != null) 'data': user!.toJson(),
      if (token != null) 'token': token,
      'requires_otp': requiresOtp,
    };
  }
}

class UserData {
  final int? id;
  final String? nationalId;
  final String? name;
  final String? email;
  final String? phone;
  final String? type;
  final String? nationality;
  final String? accountType;
  final String? module;
  final String? profilePhotoPath;

  UserData({
    this.id,
    this.nationalId,
    this.name,
    this.email,
    this.phone,
    this.type,
    this.nationality,
    this.accountType,
    this.module,
    this.profilePhotoPath,
  });

  factory UserData.fromJson(Map<String, dynamic> json) {
    return UserData(
      id: json['id'],
      nationalId: json['national_id'],
      name: json['name'],
      email: json['email'],
      phone: json['phone'],
      type: json['type'],
      nationality: json['nationality'],
      accountType: json['account_type'],
      module: json['module'],
      profilePhotoPath: json['profile_photo_path'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      if (nationalId != null) 'national_id': nationalId,
      if (name != null) 'name': name,
      if (email != null) 'email': email,
      if (phone != null) 'phone': phone,
      if (type != null) 'type': type,
      if (nationality != null) 'nationality': nationality,
      if (accountType != null) 'account_type': accountType,
      if (module != null) 'module': module,
      if (profilePhotoPath != null) 'profile_photo_path': profilePhotoPath,
    };
  }

  UserData copyWith({
    int? id,
    String? nationalId,
    String? name,
    String? email,
    String? phone,
    String? type,
    String? nationality,
    String? accountType,
    String? module,
    String? profilePhotoPath,
  }) {
    return UserData(
      id: id ?? this.id,
      nationalId: nationalId ?? this.nationalId,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      type: type ?? this.type,
      nationality: nationality ?? this.nationality,
      accountType: accountType ?? this.accountType,
      module: module ?? this.module,
      profilePhotoPath: profilePhotoPath ?? this.profilePhotoPath,
    );
  }

  @override
  String toString() {
    return 'UserData(id: $id, nationalId: $nationalId, name: $name, email: $email, phone: $phone, type: $type, nationality: $nationality, accountType: $accountType, module: $module, profilePhotoPath: $profilePhotoPath)';
  }
}
