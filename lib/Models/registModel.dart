class RegistModel {
  final String message;
  final bool status;
  final int userId;
  RegistModel({
    required this.status,
    required this.userId,
    required this.message,
  });

  factory RegistModel.fromJson({required Map<String, dynamic> json}) {
    return RegistModel(
      status: json["status"],
      userId: json["userId"],
      message: json["message"],
    );
  }
}
