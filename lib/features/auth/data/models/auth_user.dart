// MODEL FOR USER

class UserModel {
  final String uuid;
  final String? email;
  final String emailVerified;

  UserModel({
    required this.uuid,
    required this.email,
    required this.emailVerified,
  });
}