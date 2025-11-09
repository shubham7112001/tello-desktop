import 'dart:convert';
import 'dart:developer';
import 'package:devlog/app_background_services.dart/timer_bg.dart';
import 'package:devlog/db_helpers/drift_db.dart';
import 'package:devlog/models/teams_model.dart';
import 'package:devlog/shared_prefs/shared_prefs.dart';
import 'package:devlog/utilities/utils/custom_functions.dart';
import 'package:drift/drift.dart';
import 'package:flutter/material.dart';
import 'package:devlog/globals/global.dart';
import 'package:devlog/models/card_model.dart';
import 'package:devlog/models/api_calls_store.dart';

class DatabaseHelper{

  Future<Map<String, dynamic>> insertApiCallsDb(ApiCallsDbModel apiCallsDbModel) async {
    final db = AppDatabase.instance;

    // Convert data to JSON string
    final dbData = {
      "email": AppGlobals.email,
      "data": jsonEncode(apiCallsDbModel.data), // Convert map to JSON string
      "type": apiCallsDbModel.type,
    };

    debugPrint(apiCallsDbModel.toString());

    // Insert into Drift database
    await db.into(db.driftApiCallsStoringTable).insert(
      DriftApiCallsStoringTableCompanion(
        email: Value(AppGlobals.email),
        data: Value(jsonEncode(apiCallsDbModel.data)), // Store data as a JSON string
        type: Value(apiCallsDbModel.type),
        updatedAt: Value(apiCallsDbModel.updatedAt ?? DateTime.now()), // Set timestamp
      ),
    );

    debugPrint("DB UPDATE data => $dbData");
    TimerFunctions.startTimer();

    return dbData;
  }

  Future<List<CardModel>> batchInsert(List<CardModel> fetchedList) async {
    await deleteAllCardModels();
    log("Batch Insert Called");
    final db = AppDatabase.instance;

    final List<DriftCardTableCompanion> companionList = fetchedList
        .map((cardModel) => DriftCardTableCompanionExtension.fromJson(cardModel.toJson()))
        .toList();

    await db.batch((batch) {
      batch.insertAll(
        db.driftCardTable,
        companionList,
        mode: InsertMode.insertOrReplace, // Replaces if conflict occurs
      );
    });

    debugPrint("Batch return called");
    return fetchedList; // Returning the original list
  }

  Future<List<TeamModel>> batchInsertTeams(List<TeamModel> list) async{
    await deleteAllTeams();
    final db = AppDatabase.instance;
    final List<DriftTeamsCompanion> companionList = list.map((tm) => DriftTeamsCompanionExtension.fromJson(tm.toJson())).toList();
    debugPrint("teamsBatchCalled");

    await db.batch((batch){
      batch.insertAll(
        db.driftTeams, 
        companionList,
        mode: InsertMode.insertOrReplace
        );
    });
    debugPrint("team Batch return called");
    return list;
  }


  Future<void> updateCard(CardModel cardModel) async {
    final db = AppDatabase.instance;

    final companion = DriftCardTableCompanionExtension.fromJson(cardModel.toJson());

    await (db.update(db.driftCardTable)
          ..where((tbl) => tbl.id.equals(cardModel.id!))) // Ensure ID matches
        .write(companion);

    debugPrint("Card Updated: ${cardModel.id}");
  }
  
  Future<List<CardModel>> getAllCardModels() async {
    final db = AppDatabase.instance;

    final query = db.select(db.driftCardTable)
      ..where((tbl) => tbl.listName.lower().isIn(AppGlobals.listName)); // Filter by status
// Order by status

    final result = await query.get();

    // List<CardModel> list = result.map((row) => CardModel.fromDriftJson(row.toJson())).toList();
    List<CardModel> list = result.isEmpty
    ? []
    : List<CardModel>.from(result.map((row) {
        CardModel cm = CardModel.fromDriftJson(row.toJson());
        return cm;
      }));

    AppGlobals.globalList = list;
    CustomFunctions.sortByStatusAndListPriority();
    await getTeams();
    return list;
  }

  Future<List<CardModel>> getAllDoneCards() async {
    final db = AppDatabase.instance;
    debugPrint("getAllDoneCards");

    // Query only cards where status is "done"
    final query = db.select(db.driftCardTable)
      ..where((tbl) => tbl.listName.lower().isNotIn(AppGlobals.listName))
      ..where((tbl) => tbl.teamId.equals(AppGlobals.currTeam!));

    final result = await query.get();

    // Convert Drift rows to List<CardModel>
    // debugPrint(result.toString());
    List<CardModel> list = result.map((row) => CardModel.fromDriftJson(row.toJson())).toList();

    AppGlobals.doneList = list;
    log(list.length.toString());
    return list;
  }


  Future<List<ApiCallsDbModel>> getAllApiCallsDb() async {
    final db = AppDatabase.instance;

    final query = db.select(db.driftApiCallsStoringTable)
      ..orderBy([(tbl) => OrderingTerm(expression: tbl.id)]); // Order by ID

    final result = await query.get();

    // Convert Drift rows to List<ApiCallsDbModel>
    return result.map((row) => ApiCallsDbModel.fromJson(row.toJson())).toList();
  }

  Future<bool> isApiCallTableEmpty() async {
    final db = AppDatabase.instance;

    final query = db.selectOnly(db.driftApiCallsStoringTable)
      ..addColumns([db.driftApiCallsStoringTable.id]) // Select just one column
      ..limit(1); // Limit to 1 row for efficiency

    final result = await query.get();

    return result.isEmpty; // If empty, table has no data
  }

  Future<int> deleteCard(int id) async {
    final db = AppDatabase.instance;

    return await (db.delete(db.driftCardTable)
      ..where((tbl) => tbl.id.equals(id))
    ).go();
  }

  Future<int> deleteApiCallsDb(int id) async {
    final db = AppDatabase.instance;

    return await (db.delete(db.driftApiCallsStoringTable)
      ..where((tbl) => tbl.id.equals(id))
    ).go();
  }

Future<CardModel?> getSingleCardModelById(int id) async {
  final db = AppDatabase.instance;

  final result = await (db.select(db.driftCardTable)
    ..where((tbl) => tbl.id.equals(id))
  ).getSingleOrNull(); // Fetch a single record or return null

  return result != null ? CardModel.fromJson(result.toJson()) : null;
}

  Future<void> deleteAllCardModels() async {
    debugPrint("deleteAllCardModels");
    final db = AppDatabase.instance;

    await db.delete(db.driftCardTable).go(); // Deletes all records in the table
  }

  Future<void> deleteAllTeams() async {
    debugPrint("deleteAllTeamsCalled");
    final db = AppDatabase.instance;
    await db.delete(db.driftTeams).go();
  }


  Future<void> deleteAllApiCallsDb() async {
    log("deleteAllApiCallsDb");
    final db = AppDatabase.instance;

    try {
      await db.delete(db.driftApiCallsStoringTable).go(); // Deletes all records

      log("deleteAllApiCallsDb completed successfully");
    } catch (e) {
      log("Error in deleteAllApiCallsDb: $e");
    }
  }

  Future<void> getTeams() async {
    final db = AppDatabase.instance;
    try {
       final query = db.select(db.driftTeams);
       final result = await query.get();

       List<TeamModel> list = result.map((row) => TeamModel.fromDriftJson(row.toJson())).toList();

       AppGlobals.teams = list;
       int? teamId = await Prefs.getTeam();
      bool isContainTeamID = false;
      Map<int, int> map = {};
      for(var team in AppGlobals.teams){
        map[team.id] = 0;
      }
      for (var cardModel in AppGlobals.globalList) {
        int teamId = cardModel.teamId!;
        map[teamId] = (map[teamId] ?? 0) + 1;
        debugPrint(teamId.toString());
      }
      AppGlobals.teamListMap = map;
      
      if(teamId != null){
        for(int i = 0 ; i < AppGlobals.teams.length ; i ++){
          if(AppGlobals.teams[i].id == teamId){
            isContainTeamID = true;
            break;
          }
        }
      }
      if(isContainTeamID){
        AppGlobals.currTeam = teamId;
      }else{
        AppGlobals.currTeam = AppGlobals.teams[0].id;
      }
    }catch(e){
      log("Error in getting team with description : $e");
    }
  }

  Future<void> addImgPath(int cardId, String? path) async {
    final db = AppDatabase.instance;

    try{
      await db.into(db.driftUserEvents).insert(DriftUserEventsCompanion(
        cardId: Value(cardId),
        path: Value(path)
      ), mode: InsertMode.insertOrIgnore);
    }catch (e){
      debugPrint("Error while adding image path");
    }
  }

  Future<void> deleteImgPath(int cardId) async {
    final db = AppDatabase.instance;
    await (db.delete(db.driftUserEvents)
      ..where((tbl) => tbl.cardId.equals(cardId)))
      .go();
  }
}
