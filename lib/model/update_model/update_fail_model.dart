class UpdateFailModel {
  final String detail;

  const UpdateFailModel({
    required this.detail,
  });

  factory UpdateFailModel.fromJson(Map<String, dynamic> json) {
    return UpdateFailModel(
      detail: json['detail'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'detail': detail,
    };
  }

  @override
  String toString() {
    return 'ErrorResponse(detail: $detail)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is UpdateFailModel && other.detail == detail;
  }

  @override
  int get hashCode => detail.hashCode;
}