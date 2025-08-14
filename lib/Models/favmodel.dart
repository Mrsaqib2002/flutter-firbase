class UserModel {
  final String id;
  final String name;
  final String message;
  final String interest;

  UserModel({
    required this.id,
    required this.name,
    required this.message,
    required this.interest,
  });

  factory UserModel.fromDoc(Map<String, dynamic> data, String id) {
    return UserModel(
      id: id,
      name: (data['name'] ?? '').toString().trim(),
      message: (data['message'] ?? '').toString().trim(),
      interest: (data['interest'] ?? '').toString().trim(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name.trim(),
      'message': message.trim(),
      'interest': interest.trim(),
    };
  }
}
