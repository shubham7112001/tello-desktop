// import 'dart:convert';

import 'package:devlog/globals/global.dart';
import 'package:flutter/foundation.dart' show debugPrint;

// UserModel apiCallsDbModelFromJson(String str) => UserModel.fromJson(json.decode(str));

// String apiCallsDbModelToJson(UserModel data) => json.encode(data.toJson());

class UserModel {
    List<CardModel>? data;

    UserModel({
        this.data,
    });

    // factory UserModel.fromJson(Map<String, dynamic> json)  { 
    static Future<UserModel> fromJson(List<dynamic> jsonList) async {
      List<CardModel> cards = jsonList
        .map((x) => CardModel.fromJson(x as Map<String, dynamic>))
        .toList();

    return UserModel(
      data: cards,
    );

    }

    Map<String, dynamic> toJson() => {
        "data": data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class CardModel {
    int? id;
    String? slug;
    int? boardId;
    int? listId;
    String? title;
    // String? description;
    int? cardNumber;
    int? pos;
    int? totalWorkingTime;
    DateTime? dueDate;
    DateTime? startTime;
    DateTime? endTime;
    // DateTime? closedAt;
    DateTime? archivedAt;
    // DateTime? deletedAt;
    DateTime? createdAt;
    // DateTime? updatedAt;
    String? status;
    String? rework;
    bool? isDueDateComplete;
    String? boardName;
    DateTime? boardCreatedAt;
    String? listName;
    String? boardKey;
    int? teamId;
    String? teamName;
    List<String>? labels;

    CardModel({
        this.id,
        this.slug,
        this.boardId,
        this.listId,
        this.title,
        // this.description,
        this.cardNumber,
        this.pos,
        this.totalWorkingTime,
        this.dueDate,
        this.startTime,
        this.endTime,
        // this.closedAt,
        this.archivedAt,
        // this.deletedAt,
        this.createdAt,
        // this.updatedAt,
        this.status,
        this.rework,
        this.isDueDateComplete,
        this.boardName,
        this.boardCreatedAt,
        this.listName,
        this.boardKey,
        this.teamId,
        this.teamName,
        this.labels
    });

  factory CardModel.fromJson(Map<String, dynamic> json) {
    int parseTimeToSeconds(String time) {
      final parts = time.split(':');
      final hours = int.parse(parts[0]);
      final minutes = int.parse(parts[1]);
      final seconds = int.parse(parts[2]);
      return hours * 3600 + minutes * 60 + seconds;
    }
    return CardModel(
      id: int.tryParse(json["id"] ?? ""),
      slug: json["slug"],
      boardId: json["board"]?["key"]?.hashCode, // Placeholder if ID not given
      listId: json["list"]?["id"]?.hashCode,
      title: json["title"],
      cardNumber: int.tryParse(json["card_number"]?.toString() ?? ''),
      pos: int.tryParse(json["pos"]?.toString() ?? ''),
      totalWorkingTime: json["pivot"]?["total_working_time"] != null
          ? parseTimeToSeconds(json["pivot"]["total_working_time"])
          : 0,
      dueDate: json["due_date"] != null ? DateTime.tryParse(json["due_date"]) : null,
      startTime: json["pivot"]?["started_at"] != null ? DateTime.tryParse(json["pivot"]["started_at"]) : null,
      endTime: json["pivot"]?["end_time"] != null ? DateTime.tryParse(json["pivot"]["end_time"]) : null,
      archivedAt: json["archived_at"] != null ? DateTime.tryParse(json["archived_at"]) : null,
      createdAt: json["pivot"]?["created_at"] != null ? DateTime.tryParse(json["pivot"]["created_at"]) : null,
      status: json["pivot"]?["status"],
      rework: json["rework"],
      isDueDateComplete: json["is_due_date_complete"] == true,
      boardName: json["board"]?["name"],
      boardCreatedAt: null, // not present in GraphQL? keep null
      listName: json["list"]?["name"], // Adjust if actual name is available
      boardKey: json["board"]?["key"],
      teamId: json["board"]?["team"]?["id"] != null
          ? int.tryParse(json["board"]["team"]["id"].toString())
          : null,
      teamName: json["board"]?["team"]?["name"],
      labels: json["labels"] != null
          ? List<String>.from(json["labels"].map((e) => e["name"]))
          : [],
    );
  }

    Map<String, dynamic> toJson() => {
        "id": id,
        "board_id": boardId,
        "slug": slug,
        "list_id": listId,
        "title": title,
        // "description": description,
        "card_number": cardNumber,
        "pos": pos,
        "total_working_time": totalWorkingTime,
        "due_date": dueDate?.toIso8601String(),
        "start_time": startTime?.toIso8601String(),
        "end_time": endTime?.toIso8601String(),
        // "closed_at": closedAt?.toIso8601String(),
        "archived_at": archivedAt?.toIso8601String(),
        // "deleted_at": deletedAt?.toIso8601String(),
        "created_at": createdAt?.toIso8601String(),
        // "updated_at": updatedAt?.toIso8601String(),
        "status" : status,
        "rework" : rework,
        "is_due_date_complete" : isDueDateComplete,
        "board_name" : boardName,
        "board_created_at" : boardCreatedAt?.toIso8601String(),
        "list_name" : listName,
        "board_key" : boardKey,
        "team_id" : teamId,
        "team_name" : teamName,
        "labels" : labels



    };



    factory CardModel.fromDriftJson(Map<String, dynamic> json) => CardModel(
        id: json["id"],
        slug: json["slug"],
        boardId: json["boardId"],
        listId: json["listId"],
        title: json["title"],
        // description: json["description"],
        cardNumber: json["cardNumber"],
        pos: json["pos"],
        totalWorkingTime: json["totalWorkingTime"],
        dueDate: json["dueDate"] != null ? DateTime.fromMillisecondsSinceEpoch(json["dueDate"]) : null,
        startTime: json["startTime"] != null ? DateTime.fromMillisecondsSinceEpoch(json["startTime"]) : null,
        endTime: json["endTime"] != null ? DateTime.fromMillisecondsSinceEpoch(json["endTime"]) : null,
        // closedAt: json["closedAt"] != null ? DateTime.fromMillisecondsSinceEpoch(json["closedAt"]) : null,
        archivedAt: json["archivedAt"] != null ? DateTime.fromMillisecondsSinceEpoch(json["archivedAt"]) : null,
        // deletedAt: json["deletedAt"] != null ? DateTime.fromMillisecondsSinceEpoch(json["deletedAt"]) : null,
        createdAt: json["createdAt"] != null ? DateTime.fromMillisecondsSinceEpoch(json["createdAt"]) : null,
        // updatedAt: json["updatedAt"] != null ? DateTime.fromMillisecondsSinceEpoch(json["updatedAt"]) : null,
        status: json["status"],
        rework: json['rework'],
        isDueDateComplete: json['isDueDateComplete'],
        boardName: json['boardName'],
        boardCreatedAt: json["boardCreatedAt"] != null ? DateTime.fromMillisecondsSinceEpoch(json["boardCreatedAt"]) : null,
        listName: json["listName"],
        boardKey: json["boardKey"],
        teamId: json["teamId"],
        teamName: json["teamName"],
        labels: json["labels"]
    );

    @override
  String toString() {
    return 'CardModel(id: $id, title: $title, board: $boardName, list: $listName, dueDate: $dueDate)';
  }
}
