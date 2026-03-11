class User {
  final String customerId;
  final String username;
  final String? email;
  final String? fullName;
  final String? phone;
  final String? address;
  final String? avatar;
  final DateTime? dateOfBirth;
  final String? gender;

  User({
    required this.customerId,
    required this.username,
    this.email,
    this.fullName,
    this.phone,
    this.address,
    this.avatar,
    this.dateOfBirth,
    this.gender,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      customerId: json['customerId'] ?? '',
      username: json['username'] ?? '',
      email: json['email'],
      fullName: json['fullName'],
      phone: json['phone'],
      address: json['address'],
      avatar: json['avatar'],
      dateOfBirth: json['dateOfBirth'] != null 
          ? DateTime.tryParse(json['dateOfBirth']) 
          : null,
      gender: json['gender'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'customerId': customerId,
      'username': username,
      'email': email,
      'fullName': fullName,
      'phone': phone,
      'address': address,
      'avatar': avatar,
      'dateOfBirth': dateOfBirth?.toIso8601String(),
      'gender': gender,
    };
  }

  User copyWith({
    String? customerId,
    String? username,
    String? email,
    String? fullName,
    String? phone,
    String? address,
    String? avatar,
    DateTime? dateOfBirth,
    String? gender,
  }) {
    return User(
      customerId: customerId ?? this.customerId,
      username: username ?? this.username,
      email: email ?? this.email,
      fullName: fullName ?? this.fullName,
      phone: phone ?? this.phone,
      address: address ?? this.address,
      avatar: avatar ?? this.avatar,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      gender: gender ?? this.gender,
    );
  }
}
