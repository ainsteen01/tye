class SignUpFailModel {
  final String detail;

  const SignUpFailModel({required this.detail});

  factory SignUpFailModel.fromJson(Map<String, dynamic> json) {
    return SignUpFailModel(
      detail: json['detail'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'detail': detail,
    };
  }
}
