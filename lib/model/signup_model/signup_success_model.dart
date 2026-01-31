class SignUpSuccessModel {
  final String name;
  final String mobile;
  final String role;
  final int id;

  const SignUpSuccessModel({
    required this.name,
    required this.mobile,
    required this.role,
    required this.id,
  });

  factory SignUpSuccessModel.fromJson(Map<String, dynamic> json) {
    return SignUpSuccessModel(
      name: json['name'] as String,
      mobile: json['mobile'] as String,
      role: json['role'] as String,
      id: json['id'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'mobile': mobile,
      'role': role,
      'id': id,
    };
  }
}
