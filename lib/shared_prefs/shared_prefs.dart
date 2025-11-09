import 'dart:developer';

import 'package:devlog/globals/global.dart';
import 'package:devlog/utilities/app_strings/app_strings.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Prefs{
    static Future<void> getToken()async{
      SharedPreferences prefs = await SharedPreferences.getInstance(); 
      AppGlobals.authToken = prefs.getString(MyAppString.loginScreenTokenSharedPreferencesKey);
      AppGlobals.email = prefs.getString(MyAppString.email);
    }

    static Future<void> removeKeyFromSharedPreferences() async {
      log("removeKeyFromSharedPreferences");
      AppGlobals.authToken = null;
      SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.remove(MyAppString.loginScreenTokenSharedPreferencesKey);
      await prefs.remove(MyAppString.email);
      // await prefs.remove(MyAppString.lastStartTime);
      await deleteTeam();
    }

    static Future<void> setTeam(int team) async {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.setInt(MyAppString.currentTeams, team);
      AppGlobals.currTeam = team;
    }

    static Future<void> deleteTeam() async {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.remove(MyAppString.currentTeams);
      AppGlobals.currTeam = null;
    }

    static Future<int?> getTeam() async {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      final result = prefs.getInt(MyAppString.currentTeams);
      return result;
    }

    // static Future<void> setLastStartTime(DateTime date) async {
    //   SharedPreferences prefs = await SharedPreferences.getInstance();
    //   await prefs.setString(MyAppString.lastStartTime, date.toIso8601String());
    // }

    // static Future<void> removeLastStartTime()async {
    //   SharedPreferences prefs = await SharedPreferences.getInstance();
    //   await prefs.remove(MyAppString.lastStartTime);
    // }

    // static Future<DateTime?> getLastStartTime() async {
    //   SharedPreferences prefs = await SharedPreferences.getInstance();
    //   String? result = prefs.getString(MyAppString.lastStartTime);
    //   if(result != null){
    //     return DateTime.parse(result);
    //   }
    //   return null;
    // }
}