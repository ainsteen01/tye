class DeleteModelError {
  final String detail;

  const DeleteModelError({
    required this.detail,
  });

  factory DeleteModelError.fromJson(Map<String, dynamic> json) {
    return DeleteModelError(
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