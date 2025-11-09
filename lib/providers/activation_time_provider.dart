import 'dart:async';

import 'package:devlog/app_background_services.dart/user_events.dart';
import 'package:devlog/globals/api_type.dart';
import 'package:devlog/globals/global.dart';
import 'package:devlog/models/api_calls_store.dart';
import 'package:devlog/models/card_model.dart';
import 'package:flutter/material.dart';
import 'package:track_it/track_it.dart';

class ActivationTimeProvider extends ChangeNotifier {
  Timer? _workingTimer;
  int? _currWorkingTime;

  get currWorkingTime => _currWorkingTime;

  Future<void> startWorkingTimer(CardModel currentCardModel, DateTime startTime,
      {bool isLaunchView = false}) async {
    debugPrint("timer start ");
    _currWorkingTime = 0;
    if (_workingTimer != null) {
      _workingTimer!.cancel();
    }
    startEventMonitoring(currentCardModel.id!, 2);

    if (isLaunchView) {
      int totalWorkingTime =
          DateTime.now().difference(currentCardModel.startTime!).inSeconds;
      _currWorkingTime =
          (currentCardModel.totalWorkingTime ?? 0) + totalWorkingTime;
    } else {
      currentCardModel.startTime = startTime;
      currentCardModel.endTime = null;
      // Prefs.setLastStartTime(startTime);
      _currWorkingTime = currentCardModel.totalWorkingTime;
    }

    _workingTimer = Timer.periodic(const Duration(seconds: 1), (timer) async {
      debugPrint("activation periodic timer called");
      _currWorkingTime = (_currWorkingTime ?? 0) + 1;
      // if(_currWorkingTime! < 60 || (_currWorkingTime! % 60) == 0) notifyListeners();
      notifyListeners();
    });
    updateDataInApi(currentCardModel);
  }

  void stopWorkingTimer(CardModel currentCardModel, DateTime endTime) async {
    _currWorkingTime = 0;
    stopEventMonitoring();

    if (_workingTimer != null) {
      _workingTimer!.cancel();
    }
    currentCardModel.endTime = endTime;

    int totalWorkingTime =
        endTime.difference(currentCardModel.startTime ?? endTime).inSeconds;

    currentCardModel.totalWorkingTime =
        (currentCardModel.totalWorkingTime ?? 0) + totalWorkingTime;
    updateDataInApi(currentCardModel);
  }

  updateDataInApi(CardModel currentCardModel) async {
    await AppGlobals.databaseHelper.updateCard(currentCardModel);
    Map<String, dynamic> data = {
      "card_id": currentCardModel.id,
      "status": currentCardModel.status,
      "started_at": currentCardModel.startTime?.toIso8601String() ??
          DateTime.now().toIso8601String(),
      "end_time": currentCardModel.endTime?.toIso8601String(),
      "total_working_time": timeToString(currentCardModel.totalWorkingTime ?? 0)
    };
    ApiCallsDbModel apiCallsDbModel = ApiCallsDbModel(
        data: data, type: ApiCallDbHelper.getApiCall(ApiCallsDbType.update));
    await AppGlobals.databaseHelper.insertApiCallsDb(apiCallsDbModel);
  }

  startEventMonitoring(int cardId, int durationInSeconds) {
    TrackIt.startEventMonitor();
    UserEvents.startTakingScreenshot(cardId, durationInSeconds);
  }

  stopEventMonitoring() {
    UserEvents.stopTakingScreenShot();
    TrackIt.stopEventMonitor();
  }
}

String timeToString(int totalSeconds) {
  int hours = totalSeconds ~/ 3600;
  int minutes = (totalSeconds % 3600) ~/ 60;
  int seconds = totalSeconds % 60;

  String formattedTime = '${hours.toString().padLeft(2, '0')}:'
      '${minutes.toString().padLeft(2, '0')}:'
      '${seconds.toString().padLeft(2, '0')}';

  return formattedTime;
}
