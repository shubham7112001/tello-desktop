
import 'dart:developer';
import 'package:devlog/api_helper/api_main.dart';
import 'package:devlog/app_graphql/graphql_documents.dart';
import 'package:devlog/app_graphql/graphql_service.dart';
import 'package:devlog/globals/api_type.dart';
import 'package:devlog/globals/global.dart';
import 'package:devlog/models/api_calls_store.dart';
import 'package:devlog/models/api_response.dart';
import 'package:devlog/models/card_model.dart';
import 'package:devlog/models/teams_model.dart';
import 'package:devlog/shared_prefs/shared_prefs.dart';
import 'package:devlog/utilities/app_strings/app_strings.dart';
import 'package:devlog/utilities/app_url_strings/url_string.dart';
import 'package:devlog/utilities/utils/custom_functions.dart';
import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';

class ApiHelper{
  
  static Future<String> getAllUserCards() async {

    ApiResponse response = await GraphQLService.callGraphQL(query: GraphQLString.getUserDetails());

    if(response.data != null &&  response.data['user'] != null){

      final results = await Future.wait([
        TeamsList.fromJson(response.data['user']['teams']),
        UserModel.fromJson(response.data['user']['preferredCards']),
      ]);

      TeamsList teamsList = results[0] as TeamsList;
      UserModel userModel = results[1] as UserModel;

      AppGlobals.teams = teamsList.data ?? [];
      List<CardModel> list = userModel.data ?? [];

      int? teamId = await Prefs.getTeam();
      bool isContainTeamID = false;
      Map<int, int> map = {};
      for(var team in AppGlobals.teams){
        map[team.id] = 0;
      }
      for (var cardModel in list) {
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

      try {
        await Future.wait([
          AppGlobals.databaseHelper.batchInsert(list),
          AppGlobals.databaseHelper.batchInsertTeams(AppGlobals.teams),
        ]);
        AppGlobals.globalList = list;
        AppGlobals.globalList.removeWhere((card) => card.listName!.toLowerCase() != AppGlobals.listName[0] && card.listName!.toLowerCase() != AppGlobals.listName[1] );
        await CustomFunctions.sortByStatusAndListPriority();
        
        return MyAppString.success;
      } catch (e) {
        debugPrint("Error during batch inserts: $e");
        return MyAppString.fail;
      }
    }
    else {
      return response.error?.message ?? "Something went wrong";
    }

  }

static String formatDateTime(DateTime dateTime, {bool useUtc = false}) {
  final DateFormat formatter = DateFormat('yyyy-MM-dd HH:mm:ss');
  return formatter.format(useUtc ? dateTime.toUtc() : dateTime);
}

  static Future<String> updateApi(ApiCallsDbModel apiCallsDbModel, {bool? isSave}) async {
    log("update api called");

    ApiResponse apiResponse = await GraphQLService.callGraphQL(
      query: GraphQLString.updateStatus, 
      variables:
        {
          "cardId": apiCallsDbModel.data["card_id"].toString(),
          "status": apiCallsDbModel.data["status"],
          "startTime": formatDateTime(DateTime.parse(apiCallsDbModel.data["started_at"])), 
          "endTime": apiCallsDbModel.data["end_time"] != null ? formatDateTime(DateTime.parse(apiCallsDbModel.data["end_time"])) : null, 
          "totalWorkingTime": apiCallsDbModel.data["total_working_time"], 
        },
        isMutation: true
    );

    log("Data ${apiResponse.data}");
    log("Error: ${apiResponse.error?.statusCode}");
    if(apiResponse.data != null){
      return MyAppString.success;
    }
    else {
      return MyAppString.fail;
    }
    
  }

  static  Future<String> logoutUser() async {
    ApiResponse apiResponse = await MainApiHelper.apiCall(
      url: MyAppUrlString.postLogoutUrl,
      apiType: ApiType.post.method);
    
      if (apiResponse.data != null){
        await Prefs.removeKeyFromSharedPreferences();
        return MyAppString.success;
      }
      else if(apiResponse.error!.statusCode == 401){
        await Prefs.removeKeyFromSharedPreferences();
        return MyAppString.invalidate;
      }
      else {
        return apiResponse.error?.message ?? "Fail to Logout";
      }
  }

  static Future<String> addComment(ApiCallsDbModel apiCallsDbModel)async{

    log("add comment called");
    String comment = apiCallsDbModel.data['comment'];
    String cardId = "${apiCallsDbModel.data['card_id']}";

    ApiResponse apiResponse = await GraphQLService.callGraphQL(query: GraphQLString.addComment(comment, cardId), isMutation: true);

    log("Comment Response: ${apiResponse.error?.message}");
    
    if(apiResponse.data != null){
        return MyAppString.success;
    }
    else{
      return MyAppString.fail;
    }
  }

  static Future<String> addDueDate(ApiCallsDbModel apiCallsDbModel) async {

    DateTime dueDate = DateTime.parse(apiCallsDbModel.data['due_date']);
    String cardId = "${apiCallsDbModel.data['card_id']}";

    ApiResponse apiResponse = await GraphQLService.callGraphQL(query: GraphQLString.addDueDate(dueDate, cardId), isMutation: true);

    if(apiResponse.data != null){
        return MyAppString.success;
    }
    else{
      return MyAppString.fail;
    }
  }
}


