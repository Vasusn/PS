class UserProfile {
  final String name;
  final String email;
  final String phone;
  final String gender;
  final String address;
  final String city;
  final String state;
  final String pincode;

  UserProfile({
    required this.name,
    required this.email,
    required this.phone,
    required this.gender,
    required this.address,
    required this.city,
    required this.state,
    required this.pincode,
  });

  UserProfile copyWith({
    String? name,
    String? email,
    String? phone,
    String? gender,
    String? address,
    String? city,
    String? state,
    String? pincode,
  }) {
    return UserProfile(
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      gender: gender ?? this.gender,
      address: address ?? this.address,
      city: city ?? this.city,
      state: state ?? this.state,
      pincode: pincode ?? this.pincode,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'email': email,
      'phone': phone,
      'gender': gender,
      'address': address,
      'city': city,
      'state': state,
      'pincode': pincode,
    };
  }

  factory UserProfile.fromJson(Map<String, dynamic> json) {
    return UserProfile(
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'] ?? '',
      gender: json['gender'] ?? 'Male',
      address: json['address'] ?? '',
      city: json['city'] ?? '',
      state: json['state'] ?? '',
      pincode: json['pincode'] ?? '',
    );
  }
}
