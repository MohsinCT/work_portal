class UserModel {
  final String name;
  final String email;
  final String employeeId;
  final String uid;

  UserModel({
    required this.name,
    required this.email,
    required this.employeeId,
    required this.uid,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'email': email,
      'employeeId': employeeId,
      'uid': uid,
    };
  }

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      name: json['name'],
      email: json['email'],
      employeeId: json['employeeId'],
      uid: json['uid'],
    );
  }
}
