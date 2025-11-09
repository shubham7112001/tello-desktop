// To parse this JSON data, do
//
//     final floatingWindowModel = floatingWindowModelFromJson(jsonString);

import 'dart:convert';

FloatingWindowModel floatingWindowModelFromJson(String str) => FloatingWindowModel.fromJson(json.decode(str));

String floatingWindowModelToJson(FloatingWindowModel data) => json.encode(data.toJson());

class FloatingWindowModel {
    String? result;
    List<Datum>? data;

    FloatingWindowModel({
        this.result,
        this.data,
    });

    factory FloatingWindowModel.fromJson(Map<String, dynamic> json) => FloatingWindowModel(
        result: json["result"],
        data: json["data"] == null ? [] : List<Datum>.from(json["data"]!.map((x) => Datum.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "result": result,
        "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
    };
}

class Datum {
    int? id;
    int? userId;
    int? cardId;
    String? comment;
    DateTime? editedAt;
    DateTime? createdAt;
    User? user;

    Datum({
        this.id,
        this.userId,
        this.cardId,
        this.comment,
        this.editedAt,
        this.createdAt,
        this.user,
    });

    factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["id"],
        userId: json["user_id"],
        cardId: json["card_id"],
        comment: json["comment"],
        editedAt: json["edited_at"] == null ? null : DateTime.parse(json["edited_at"]),
        createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
        user: json["user"] == null ? null : User.fromJson(json["user"]),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "user_id": userId,
        "card_id": cardId,
        "comment": comment,
        "edited_at": editedAt?.toIso8601String(),
        "created_at": createdAt?.toIso8601String(),
        "user": user?.toJson(),
    };
}

class User {
    int? id;
    bool? activeCard;
    String? name;
    String? email;
    String? username;
    DateTime? emailVerifiedAt;
    DateTime? twoFactorConfirmedAt;
    int? currentTeamId;
    String? profilePhotoPath;
    DateTime? deletedAt;
    DateTime? createdAt;
    DateTime? updatedAt;
    String? profilePhotoUrl;

    User({
        this.id,
        this.activeCard,
        this.name,
        this.email,
        this.username,
        this.emailVerifiedAt,
        this.twoFactorConfirmedAt,
        this.currentTeamId,
        this.profilePhotoPath,
        this.deletedAt,
        this.createdAt,
        this.updatedAt,
        this.profilePhotoUrl,
    });

    factory User.fromJson(Map<String, dynamic> json) => User(
        id: json["id"],
        activeCard: json["active_card"],
        name: json["name"],
        email: json["email"],
        username: json["username"],
        emailVerifiedAt: json["email_verified_at"] == null ? null : DateTime.parse(json["email_verified_at"]),
        twoFactorConfirmedAt: json["two_factor_confirmed_at"] == null ? null : DateTime.parse(json["two_factor_confirmed_at"]),
        currentTeamId: json["current_team_id"],
        profilePhotoPath: json["profile_photo_path"],
        deletedAt: json["deleted_at"] == null ? null : DateTime.parse(json["deleted_at"]),
        createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
        profilePhotoUrl: json["profile_photo_url"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "active_card": activeCard,
        "name": name,
        "email": email,
        "username": username,
        "email_verified_at": emailVerifiedAt?.toIso8601String(),
        "two_factor_confirmed_at": twoFactorConfirmedAt?.toIso8601String(),
        "current_team_id": currentTeamId,
        "profile_photo_path": profilePhotoPath,
        "deleted_at": deletedAt?.toIso8601String(),
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "profile_photo_url": profilePhotoUrl,
    };
}
