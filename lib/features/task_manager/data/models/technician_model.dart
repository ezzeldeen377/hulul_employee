class TechnicianModel {
  final int id;
  final String name;
  final String? phone;
  final String? profilePhotoUrl;

  TechnicianModel({
    required this.id,
    required this.name,
    this.phone,
    this.profilePhotoUrl,
  });

  factory TechnicianModel.fromJson(Map<String, dynamic> json) {
    return TechnicianModel(
      id: json['id'],
      name: json['name'],
      phone: json['phone'],
      profilePhotoUrl: json['profile_photo_url'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'phone': phone,
      'profile_photo_url': profilePhotoUrl,
    };
  }
}
