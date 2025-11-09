import 'dart:io';

import 'package:devlog/db_helpers/db_helper.dart';
import 'package:devlog/models/card_model.dart';
import 'package:devlog/models/teams_model.dart';
import 'package:flutter/material.dart';
import 'package:system_tray/system_tray.dart';

class AppGlobals{
  static bool windowHandler = false;
  static List<CardModel> globalList= [];
  static DatabaseHelper databaseHelper = DatabaseHelper();
  static Map<String, Color>  ownerInitialMap = {};
  static final AppWindow appWindow = AppWindow();
  static final SystemTray systemTray = SystemTray();
  static String? authToken;
  static Platform? platform;
  static const List<String> status = ["inactive","active","done"];
  static List<CardModel> doneList = [];
  static String? email;
  static List<TeamModel> teams = [];
  static int? currTeam;
  static Map<int, int> teamListMap = {};
  static int? userId = 21;


  // 0 -> To Do
  // 1 -> In Progress
  // 2 -> Done
  static List<int> listStatus = [0, 1, 2];
  static const List<String> listName = ["todo", "in progress"];

  static Map<String, String> apiType = {
    "update" : "update",
    "comment" : "comment"
  };
  

}