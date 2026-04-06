class UserModel {
  final String id;
  final String username;
  final DateTime dateOfBirth;
  final String gender;

  const UserModel({
    required this.id,
    required this.username,
    required this.dateOfBirth,
    required this.gender,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] ?? '',

      dateOfBirth: json['date_of_birth'] != null
          ? (json['date_of_birth'] is String
                ? DateTime.tryParse(json['date_of_birth']) ?? DateTime.now()
                : json['date_of_birth'].toDate())
          : DateTime.now(),

      gender: json['gender'] ?? '',
      username: json['username'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'date_of_birth': dateOfBirth,
      'gender': gender,
      'username': username, 
    };
  }

  UserModel copyWith({
    String? id,
    String? username,
    DateTime? dateOfBirth,
    String? gender,
  }) {
    return UserModel(
      id: id ?? this.id,
      username: username ?? this.username,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      gender: gender ?? this.gender,
    );
  }
}
