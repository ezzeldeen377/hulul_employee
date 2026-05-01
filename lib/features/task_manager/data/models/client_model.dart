class ClientModel {
  final int id;
  final String name;
  final String? phone;
  final String? address;
  final String? profilePhotoUrl;

  ClientModel({
    required this.id,
    required this.name,
    this.phone,
    this.address,
    this.profilePhotoUrl,
  });

  factory ClientModel.fromJson(Map<String, dynamic> json) {
    return ClientModel(
      id: json['id'],
      name: json['name'],
      phone: json['phone'],
      address: json['address'],
      profilePhotoUrl: json['profile_photo_url'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'phone': phone,
      'address': address,
      'profile_photo_url': profilePhotoUrl,
    };
  }
}
