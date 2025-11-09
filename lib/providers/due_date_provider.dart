import 'dart:async';

import 'package:devlog/globals/api_type.dart';
import 'package:devlog/globals/global.dart';
import 'package:devlog/models/api_calls_store.dart';
import 'package:devlog/models/card_model.dart';
import 'package:devlog/utilities/app_buttons/app_buttons.dart';
import 'package:devlog/utilities/app_colors/app_colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class DueDateProvider extends ChangeNotifier{
  DateTime currentTime = DateTime.now();
  late Timer _timer;

  DueDateProvider() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      currentTime = DateTime.now();
      notifyListeners();
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  void showCupertinoDateTime(BuildContext context, DateTime selectedDate, CardModel cardModel) {
    DateTime currentDate = DateTime.now();
    if (!selectedDate.isAfter(currentDate)) {
      selectedDate = currentDate;
    }
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog( // <-- This wraps the content properly
          backgroundColor: Colors.transparent, // optional: if you want a transparent background outside
          insetPadding: const EdgeInsets.all(24),
          child: Container(
            height: 250,
            width: 340,
            padding: const EdgeInsets.all(8),
            decoration: const BoxDecoration(
              gradient: AppColors.datePickerBackgroundGradient,
              borderRadius: BorderRadius.all(Radius.circular(12)),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [

                Expanded(
                  child: CupertinoTheme(
                    data: const CupertinoThemeData(
                        brightness: Brightness.dark,
                    ),
                    child: CupertinoDatePicker(
                      key: UniqueKey(),
                      mode: CupertinoDatePickerMode.dateAndTime,
                      use24hFormat: true,
                      minimumDate: currentDate,
                      initialDateTime: selectedDate,
                      onDateTimeChanged: (DateTime newDateTime) {
                        if (newDateTime.isAfter(DateTime.now())) {
                          selectedDate = newDateTime;
                          notifyListeners();
                        }
                      },
                    ),
                  ),
                ),
                // const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    myAppButton(
                      color: AppColors.ligthBlue,
                      text: "Cancel",
                      radius: 8,
                      fun: (){
                        Navigator.pop(context);
                      }
                    ),
                    myAppButton(
                      fun:() async{

                        Map<String,dynamic> data = {
                          "card_id" : cardModel.id,
                          "due_date" : DateFormat('yyyy-MM-dd HH:mm:ss').format(selectedDate),
                          "updated_at" : DateFormat('yyyy-MM-dd HH:mm:ss').format(DateTime.now())
                        };
                        debugPrint(data.toString());
                        ApiCallsDbModel apiCallsDbModel = ApiCallsDbModel(data: data, type: ApiCallDbHelper.getApiCall(ApiCallsDbType.duedate));
                        cardModel.dueDate = selectedDate;
                        await AppGlobals.databaseHelper.updateCard(cardModel);
                        await AppGlobals.databaseHelper.insertApiCallsDb(apiCallsDbModel);
                        Navigator.pop(context);
                        notifyListeners();
                      },
                      width: 100,
                      color: AppColors.ligthBlue,
                      radius: 8,
                      text: "Set due date",
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}