import 'dart:convert';
import 'dart:io';

import 'package:devlog/db_helpers/string_list_converter_drift.dart';
import 'package:devlog/models/drift_db_models.dart';
import 'package:devlog/utilities/app_strings/app_strings.dart';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
// import 'package:sqlcipher_flutter_libs/sqlcipher_flutter_libs.dart';

part 'drift_db.g.dart';

// Run this line in terminal on any changes in the database structure
//flutter packages pub run build_runner build --delete-conflicting-outputs
@DriftDatabase(tables: [DriftCardTable, DriftApiCallsStoringTable, DriftTeams, DriftUserEvents])
class AppDatabase extends _$AppDatabase {

  AppDatabase._internal() : super(_openConnection());

  static final AppDatabase instance = AppDatabase._internal();

  @override
  int get schemaVersion => 1;
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final appDir = await getApplicationSupportDirectory();
    final dbPath = p.join(appDir.path,MyAppString.databaseFolder, MyAppString.databaseName);
    final token = RootIsolateToken.instance!;
    debugPrint(dbPath);
    final file = File(p.join(dbPath));
    String key = "dcea55a508ed3c9ecf7f20da65251493";
    return NativeDatabase.createInBackground(
      file,
      isolateSetup: () async {
        BackgroundIsolateBinaryMessenger.ensureInitialized(token);
      },
      setup: (rawDb) {
    rawDb.execute("PRAGMA key = '$key';");
    
    rawDb.config.doubleQuotedStringLiterals = false;
  },
      );
  });
}


extension DriftCardTableExtension on DriftCardTable {
  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "slug": slug,
      "board_id": boardId,
      "list_id": listId,
      "title": title,
      "card_number": cardNumber,
      "pos" : pos,
      "due_date": dueDate,
      "archived_at": archivedAt,
      "created_at": createdAt,
      "status": status,
      "rework" : rework,
      "is_due_date_complete" : isDueDateComplete,
      "board_name" : boardName,
      "board_created_at" : boardCreatedAt,
      "list_name" : listName,
      "board_key" : boardKey,
      "team_id" : teamId,
      "team_name" : teamName,
      "labels" : labels
    };
  }
}

extension DriftCardTableCompanionExtension on DriftCardTableCompanion {
  static DriftCardTableCompanion fromJson(Map<String, dynamic> json) {
    return DriftCardTableCompanion(
      id: json["id"] != null ? Value(json["id"]) : const Value.absent(),
      slug: json["slug"] != null ? Value(json["slug"]) : const Value.absent(),
      boardId: json["board_id"] != null ? Value(json["board_id"]) : const Value.absent(),
      listId: json["list_id"] != null ? Value(json["list_id"]) : const Value.absent(),
      title: json["title"] != null ? Value(json["title"]) : const Value.absent(),
      cardNumber: json["card_number"] != null ? Value(json["card_number"]) : const Value.absent(),
      pos: json["pos"] != null ? Value(json["pos"]) : const Value.absent(),
      totalWorkingTime: json["total_working_time"] != null ? Value(json["total_working_time"]) : const Value.absent(),
      dueDate: json["due_date"] != null ? Value(DateTime.parse(json["due_date"])) : const Value.absent(),
      startTime: json["start_time"] != null ? Value(DateTime.parse(json["start_time"])) : const Value.absent(),
      endTime: json["end_time"] != null ? Value(DateTime.parse(json["end_time"])) : const Value.absent(),
      archivedAt: json["archived_at"] != null ? Value(DateTime.parse(json["archived_at"])) : const Value.absent(),
      createdAt: json["created_at"] != null ? Value(DateTime.parse(json["created_at"])) : const Value.absent(),
      status: json["status"] != null ? Value(json["status"]) : const Value.absent(),
      rework: json["rework"] != null ? Value(json["rework"]) : const Value.absent(),
      isDueDateComplete: json["is_due_date_complete"] != null ? Value(json["is_due_date_complete"]) : const Value.absent(),
      boardName: json["board_name"] != null ? Value(json["board_name"]) : const Value.absent(),
      boardCreatedAt: json["board_created_at"] != null ? Value(DateTime.parse(json["board_created_at"])) : const Value.absent(),
      listName : json["list_name"] != null ? Value(json["list_name"]) : const Value.absent(),
      boardKey : json["board_key"] != null ? Value(json["board_key"]) : const Value.absent(),
      teamId : json["team_id"] != null ? Value(json["team_id"]) : const Value.absent(),
      teamName : json["team_name"] != null ? Value(json["team_name"]) : const Value.absent(),
      labels: json["labels"] != null
    ? Value((json["labels"] is String)
        ? const StringListConverter().fromSql(json["labels"])
        : List<String>.from(json["labels"]))
    : const Value.absent(),
    );
  }
}


extension DriftApiCallsStoringTableCompanionExtension on DriftApiCallsStoringTable {
  static DriftApiCallsStoringTableCompanion fromJson(Map<String, dynamic> json) {
    return DriftApiCallsStoringTableCompanion(
      id: Value(json["id"]),
      data: Value(jsonEncode(json["data"])),  // Store data as JSON string
      type: Value(json["type"]),
      updatedAt: Value(DateTime.parse(json["updated_at"])),
    );
  }

  static Map<String, dynamic> toJson(DriftApiCallsStoringTable row) {
    return {
      "id": row.id,
      "data": row.data, // Convert JSON string back to Map
      "type": row.type,
      "updated_at": row.updatedAt,
    };
  }
}


extension DriftTeamsCompanionExtension on DriftTeams {
  static DriftTeamsCompanion fromJson(Map<String, dynamic> json) {
    return DriftTeamsCompanion(
      id: Value(json["id"]),
      name: Value(json["name"])
    );
  }

  // static Map<String, dynamic> toJson(DriftTeams row) {
  //   return {
  //     "id": row.id,
  //     "name": row.name
  //   };
  // }
}
