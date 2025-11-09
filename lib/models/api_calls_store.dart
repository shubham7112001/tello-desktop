

import 'dart:convert';

ApiCallsDbModel apiCallsDbModelFromJson(String str) => ApiCallsDbModel.fromJson(json.decode(str));

String apiCallsDbModelToJson(ApiCallsDbModel data) => json.encode(data.toJson());


class ApiCallsDbModel {
  int? id;
  Map<String,dynamic> data;
  String type;
  DateTime? updatedAt;

  ApiCallsDbModel({
     this.id,
    required this.data,
    required this.type,
    this.updatedAt,
  });

  factory ApiCallsDbModel.fromJson(Map<String, dynamic> json) => ApiCallsDbModel(
    id: json['id'],
    data: jsonDecode( json['data']),
    type: json['type'],
    updatedAt: json['updated_at'] != null ? DateTime.parse(json['updated_at']) : null,
  );

  Map<String, dynamic> toJson() => {
    "id" : id,
    "data": data,
    "type": type,
    "updated_at": updatedAt?.toUtc().toIso8601String()
  };
}

