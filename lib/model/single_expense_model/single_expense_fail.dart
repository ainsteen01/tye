class SingleExpenseFailModel {
  final String detail;

  const SingleExpenseFailModel({
    required this.detail,
  });

  factory SingleExpenseFailModel.fromJson(Map<String, dynamic> json) {
    return SingleExpenseFailModel(
      detail: json['detail'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'detail': detail,
    };
  }

  @override
  String toString() {
    return 'ApiError{detail: $detail}';
  }
}