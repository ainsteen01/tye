class LoginValidationFailModel {
  final String detail;

  const LoginValidationFailModel({required this.detail});

  factory LoginValidationFailModel.fromJson(Map<String, dynamic> json) {
    return LoginValidationFailModel(
      detail: json['detail'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'detail': detail,
    };
  }
}
