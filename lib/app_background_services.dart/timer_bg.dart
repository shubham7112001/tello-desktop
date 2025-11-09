import 'dart:async';
import 'dart:developer';

import 'package:devlog/api_helper/api_helper.dart';
import 'package:devlog/globals/api_type.dart';
import 'package:devlog/globals/global.dart';
import 'package:devlog/models/api_calls_store.dart';
import 'package:devlog/utilities/app_strings/app_strings.dart';

class TimerFunctions{
  static Timer? _timer;
  static bool _timerActivated = false;
  static bool _apiCalling = false;
  static startTimer() {
    // Run the function once immediately
    log("Start Timer Called with timer Activated => $_timerActivated");
    
    if(!_timerActivated){
      _timerFunction();

    // Set up the periodic timer
      _timer = Timer.periodic(const Duration(seconds: 3), (Timer t) {
        if(!_apiCalling){
           _timerFunction();
           log("Timer Function Called In Timer");
        }
      });
      _timerActivated = true;
    }
  }

  static _timerFunction() async {
    _apiCalling = true;
    List<ApiCallsDbModel> dataList = await AppGlobals.databaseHelper.getAllApiCallsDb();
    log(dataList.toString());
    for (ApiCallsDbModel apicall in dataList) {
      log(apicall.type.toString());
      try {
        String? res;
        if(apicall.type == ApiCallDbHelper.getApiCall(ApiCallsDbType.update)){
          res = await ApiHelper.updateApi(apicall);
          
        }
        else if(apicall.type ==ApiCallDbHelper.getApiCall(ApiCallsDbType.comment)){
          log(apicall.data.toString());
          res = await ApiHelper.addComment(apicall);
        }
        
        else if(apicall.type ==ApiCallDbHelper.getApiCall(ApiCallsDbType.duedate)){
          res = await ApiHelper.addDueDate(apicall);
        }
        
        if(res == MyAppString.success){
          await AppGlobals.databaseHelper.deleteApiCallsDb(apicall.id!);
        }
        else if(res == MyAppString.fail) {
          break;
        }
        
        
      } catch (e) {
        log("Some error occurred $e");
        _apiCalling = false;
        break;
      }
    }

    if (await isTimerRequired()) {
      log("Timer.cancel called");
      _timer!.cancel();
      _timerActivated = false;
      _apiCalling = false;
    }
    _apiCalling = false;
  }
  static   isTimerRequired() async {
    return await AppGlobals.databaseHelper.isApiCallTableEmpty();
  }
}