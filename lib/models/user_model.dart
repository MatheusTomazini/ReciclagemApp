class UserModel {
  final String id;
  final String email;
  final String name;
  int points;

  UserModel({
    required this.id,
    required this.email,
    required this.name,
    this.points = 0,
  });

  // Factory constructor to create UserModel from Firestore document
  factory UserModel.fromMap(Map<String, dynamic> data, String id) {
    return UserModel(
      id: id,
      email: data['email'] ?? '',
      name: data['name'] ?? '',
      points: data['points'] ?? 0,
    );
  }

  // Convert UserModel to Map for Firestore
  Map<String, dynamic> toMap() {
    return {
      'email': email,
      'name': name,
      'points': points,
    };
  }
}