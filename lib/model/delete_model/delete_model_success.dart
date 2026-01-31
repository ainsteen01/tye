class DeleteModelSuccess {
  final String status;
  final int id;

  const DeleteModelSuccess({
    required this.status,
    required this.id,
  });

  factory DeleteModelSuccess.fromJson(Map<String, dynamic> json) {
    return DeleteModelSuccess(
      status: json['status'] as String,
      id: json['id'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'id': id,
    };
  }

  @override
  String toString() {
    return 'MyModel(status: $status, id: $id)';
  }

  // Optional: CopyWith method for immutability
  DeleteModelSuccess copyWith({
    String? status,
    int? id,
  }) {
    return DeleteModelSuccess(
      status: status ?? this.status,
      id: id ?? this.id,
    );
  }
}