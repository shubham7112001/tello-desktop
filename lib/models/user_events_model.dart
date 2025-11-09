class UserEventModel {
  int? cardId;
  String? path;
  DateTime? createdAt;

  UserEventModel({this.cardId, this.path, this.createdAt});

  // Factory constructor to create an instance from a map (JSON)
  factory UserEventModel.fromJson(Map<String, dynamic> json) {
    return UserEventModel(
      cardId: json['card_id'] as int?,
      path: json['path'] as String?,
      createdAt: json['created_at'] != null ? DateTime.parse(json['created_at']) : null
    );
  }

  // Method to convert instance to a map (JSON)
  Map<String, dynamic> toJson() {
    return {
      'card_id': cardId,
      'path': path,
      'created_at' : createdAt?.toIso8601String()
    };
  }
}
