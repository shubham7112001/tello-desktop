// ignore_for_file: use_build_context_synchronously

import 'dart:async';
import 'dart:developer';
import 'package:devlog/globals/api_type.dart';
import 'package:devlog/models/api_calls_store.dart';
import 'package:devlog/models/teams_model.dart';
import 'package:devlog/providers/activation_time_provider.dart';
import 'package:devlog/screens/HomeScreen/home_screen.dart';
import 'package:devlog/shared_prefs/shared_prefs.dart';
import 'package:devlog/utilities/app_buttons/app_buttons.dart';
import 'package:devlog/utilities/app_text_styles/my_app_text_styles.dart';
import 'package:devlog/utilities/utils/helper_function.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import 'package:devlog/globals/global.dart';
import 'package:devlog/models/card_model.dart';
import 'package:devlog/api_helper/api_helper.dart';
import 'package:provider/provider.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:devlog/networks/network_connectivity.dart';
import 'package:devlog/utilities/app_assets/app_asset.dart';
import 'package:devlog/utilities/app_colors/app_colors.dart';
import 'package:devlog/screens/AuthScreens/login_screen.dart';
import 'package:devlog/utilities/app_strings/app_strings.dart';
import 'package:devlog/utilities/app_dialog_box/custom_dialog.dart';
import 'package:devlog/utilities/app_dialog_box/simple_dialog.dart';

class HomeScreenProvider extends ChangeNotifier {
  DateTime? _selectedDate;
  TimeOfDay? _selectedTime ;
  // bool? _isShowDropDown = false;
  final DateTime _dateValue = DateTime.now();
  final ScrollController _scrollController = ScrollController();
  final GlobalKey<AnimatedListState> _animationKey =
      GlobalKey<AnimatedListState>();
  final TextEditingController _textEditingController = TextEditingController();
  final TextEditingController _filterController = TextEditingController();
  bool _isVisibileProgressBar = false;
  int? _currTeam;
  Timer? _workingTimer;
  int? _currWorkingTime;

  get filterController => _filterController;
  get dateValue => _dateValue;
  get selectedTime => _selectedTime;
  get animationKey => _animationKey;
  // get isShowDropDown => _isShowDropDown;
  get scrollController => _scrollController;
  get textEditingController => _textEditingController;
  get isVisibileProgressBar => _isVisibileProgressBar;
  get currTeam => _currTeam;
  get currWorkingTime => _currWorkingTime;

  setCurrTeam(TeamModel team) async {
    _currTeam = team.id;
    AppGlobals.currTeam = team.id;
    await Prefs.setTeam(team.id);
    notifyListeners();
  }

  updateIsVisibleProgressBar(bool val){
    log("UPDATe Callled");
    _isVisibileProgressBar = val;
    notifyListeners();
  }

  updateUI(){
    notifyListeners();
  }



  void addItem(int index, CardModel cardModel) {
    log("Add Item Animation State => ${animationKey.currentState}");
    AppGlobals.globalList.insert(index, cardModel);
    animationKey.currentState
        ?.insertItem(index, duration: const Duration(milliseconds: 700));
    // notifyListeners();
  }

  // void removeItem(int index, CardModel cardModel){
  //   _animationKey.currentState?.removeItem(index, (context,animation) {
  // animation.addStatusListener((status) {
  //   if(status == AnimationStatus.dismissed){
  //     AppGlobals.globalList.removeAt(index);
  //   }
  // });
  //     return SizeTransition(
  //       sizeFactor: animation ,
  //     // position: animation.drive(
  //     //   Tween<Offset>(begin:  Offset(0, -index.toDouble()), end:  const Offset(0,0.2))
  //     //       .chain(CurveTween(curve: Curves.ease)),),
  //   child:CardContainer(currentCardModel: cardModel,index: index ));
  //   });
  // }

  Future removeItem(int index, CardModel cardModel) async {
    
    Duration duration = const Duration(milliseconds: 700);
    //  animationKey.currentState?.removeItem(index ,
    //             (context, animation) {
    //                 // animation.addStatusListener((status) {
    //                 //   if(status == AnimationStatus.dismissed){
    //                 //     AppGlobals.globalList.removeAt(index);
    //                 //   }
    //                 // });
    //             return SizeTransition(
    //                 sizeFactor: animation,
    //                 child: CardContainer(
    //                   currentCardModel: cardModel,
    //                   index: index ,
    //                 ));
    //           }, duration: duration);

    // log("Remove Item Animation State => ${_animationKey.currentState}");
    // if (index > 0) {
    //   index == 1
    //       ? animationKey.currentState?.removeItem(index - 1,
    //           (context, animation) {
    //           return SizeTransition(
    //               sizeFactor: animation,
    //               child: CardContainer(
    //                 currentCardModel: cardModel,
    //                 index: index - 1,
    //               ));
    //         }, duration: duration)
    //       : animationKey.currentState?.removeItem(index - 1,
    //           (context, animation) {
    //           return SlideTransition(
    //             // sizeFactor: animation,
    //               position: animation.drive(Tween<Offset>(
    //                       begin: Offset(0, -index.toDouble()),
    //                       end: const Offset(0, 0.2))
    //                   .chain(CurveTween(curve: Curves.ease))),
    //               child: CardContainer(
    //                 currentCardModel: cardModel,
    //                 index: index,
    //               ));
    //         }, duration: duration);
    // } else {
    //   animationKey.currentState?.removeItem(index, (context, animation) {
    //     return SizeTransition(
    //         sizeFactor: animation,
    //         child: CardContainer(
    //           currentCardModel: cardModel,
    //           index: index - 1,
    //         ));
    //   }, duration: duration);
    // }
    AppGlobals.globalList.removeAt(index);
    notifyListeners();

 
  }

  // updateDataInApi(CardModel currentCardModel) async {
  //   await AppGlobals.databaseHelper.updateCard(currentCardModel);
  //   Map<String, dynamic> data = {
  //     "card_id": currentCardModel.id,
  //     "status": currentCardModel.status,
  //     // "updated_at" : currentCardModel.updatedAt?.toIso8601String()
  //   };
  //   ApiCallsDbModel apiCallsDbModel = ApiCallsDbModel(
  //       data: data, type: ApiCallDbHelper.getApiCall(ApiCallsDbType.update));
  //   await AppGlobals.databaseHelper.insertApiCallsDb(apiCallsDbModel);
  // }

  updateOnTapStartPause(
      CardModel currentCardModel, int index, BuildContext context) async {
    final activationProvider =
        Provider.of<ActivationTimeProvider>(context, listen: false);
    DateTime currTime = DateTime.now();

    // currentCardModel.startTime ??= DateTime.now();
    // log(DateTime.timestamp().toIso8601String());
    if (index == 0) {
      // currentCardModel.listId == AppGlobals.listStatus[0]
      currentCardModel.status == AppGlobals.status[0]
          ? {currentCardModel.status = AppGlobals.status[1]}
          : {currentCardModel.status = AppGlobals.status[0]};

      currentCardModel.status == AppGlobals.status[1]
          ? activationProvider.startWorkingTimer(currentCardModel, currTime)
          : activationProvider.stopWorkingTimer(currentCardModel, currTime);
    } else {
      if (AppGlobals.globalList[0].status == AppGlobals.status[1]) {
        AppGlobals.globalList[0].status = AppGlobals.status[0];
        // DateTime? lastStartTime = await Prefs.getLastStartTime(); // in epoch (int), converted to DateTime
        AppGlobals.globalList[0].endTime = null;
        int totalWorkingTime =
            currTime.difference(AppGlobals.globalList[0].startTime!).inSeconds;

        AppGlobals.globalList[0].totalWorkingTime =
            (AppGlobals.globalList[0].totalWorkingTime ?? 0) + totalWorkingTime;
        // }

        await AppGlobals.databaseHelper.updateCard(AppGlobals.globalList[0]);
        activationProvider.updateDataInApi(AppGlobals.globalList[0]);
      }
      AppGlobals.globalList[index].status = AppGlobals.status[1];

      onReorder(index, 0);
      currentCardModel.status = AppGlobals.status[1];
      activationProvider.startWorkingTimer(currentCardModel, currTime);
    }

    notifyListeners();
  }

  // Future<void> startWorkingTimer(CardModel currentCardModel, DateTime startTime, {bool isLaunchView = false}) async {
  //   debugPrint("timer start ");
  //   if(_workingTimer != null){
  //     _workingTimer!.cancel();
  //   }
  //   if(isLaunchView){
  //     DateTime? lastStartTime = await Prefs.getLastStartTime();
  //     if(lastStartTime != null){
  //       int totalWorkingTime = DateTime.now().difference(lastStartTime).inSeconds;
  //       _currWorkingTime = (_currWorkingTime ?? 0) + totalWorkingTime;
  //     }

  //   }else{
  //     currentCardModel.startTime ??= startTime;
  //     Prefs.setLastStartTime(startTime);
  //     _currWorkingTime = currentCardModel.totalWorkingTime;
  //   }

  //   _workingTimer = Timer.periodic(const Duration(seconds: 1), (timer) async {
  //     debugPrint("periodic timer called");
  //     _currWorkingTime = (_currWorkingTime ?? 0) + 1;
  //     if(_currWorkingTime! < 60 || (_currWorkingTime! % 60) == 0) notifyListeners();
  //   });
  //   updateDataInApi(currentCardModel);
  // }

  // void stopWorkingTimer(CardModel currentCardModel, DateTime endTime) async{
  //   debugPrint("timer stop");
  //   if(_workingTimer != null){
  //     _workingTimer!.cancel();
  //   }
  //   DateTime? lastStartTime = await Prefs.getLastStartTime(); // in epoch (int), converted to DateTime
  //   currentCardModel.endTime = endTime;

  //   if (lastStartTime != null) {

  //     int totalWorkingTime = endTime.difference(lastStartTime).inSeconds;

  //     currentCardModel.totalWorkingTime = (currentCardModel.totalWorkingTime ?? 0) +  totalWorkingTime;
  //   }
  //   Prefs.removeLastStartTime();
  //   updateDataInApi(currentCardModel);
  // }

  void onReorder(int oldIndex, int newIndex) async {
    // log("Old Index => $oldIndex and New Index => $newIndex");
    if (newIndex > oldIndex) {
      newIndex -= 1;
    }
    final CardModel selectedCard = AppGlobals.globalList.elementAt(oldIndex);

    await removeItem(oldIndex, selectedCard);
    log("${AppGlobals.globalList.length}");
    addItem(newIndex, selectedCard);
    log("${AppGlobals.globalList.length}");
    // notifyListeners();
  }

  // Future selectDateFromUI(BuildContext context, CardModel cardModel) async {
  //   await dateCustomPicker(context, cardModel);
  //   log("SelectDateFrom Ui => $_selectedDate");
  // }

  //  Future<void> selectTime(BuildContext context, DateTime focusedDay,CardModel cardModel) async {
  //   final TimeOfDay? picked = await showTimePicker(
  //     context: context,
  //     initialEntryMode: TimePickerEntryMode.input,
  //     initialTime: TimeOfDay.now()
  //   );
  //   if (picked != null) {
  //       final DateTime dueDate = DateTime(
  //         focusedDay.year,
  //         focusedDay.month,
  //         focusedDay.day,
  //         picked.hour,
  //         picked.minute,
  //       );

  //       Map<String,dynamic> data = {
  //         "card_id" : cardModel.id,
  //         "due_date" : DateFormat('yyyy-MM-dd HH:mm:ss').format(dueDate),
  //         "updated_at" : DateTime.now()
  //       };
  //       ApiCallsDbModel apiCallsDbModel = ApiCallsDbModel(data: data, type: ApiCallDbHelper.getApiCall(ApiCallsDbType.duedate));
  //       cardModel.dueDate = dueDate;
  //       await AppGlobals.databaseHelper.updateCard(cardModel);
  //       await AppGlobals.databaseHelper.insertApiCallsDb(apiCallsDbModel);
  //       notifyListeners();

  //   }
  // }

// void showDialogPicker(Widget child, BuildContext context) {
//     showCupertinoModalPopup<void>(
//       context: context,
//       builder:
//           (BuildContext context) => Container(
//             height: 216,
//             padding: const EdgeInsets.only(top: 6.0),
//             // The Bottom margin is provided to align the popup above the system
//             // navigation bar.
//             margin: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
//             // Provide a background color for the popup.
//             color: CupertinoColors.systemBackground.resolveFrom(context),
//             // Use a SafeArea widget to avoid system overlaps.
//             child: SafeArea(top: false, child: child),
//           ),
//     );
//   }

  // dateCustomPicker(BuildContext context, CardModel cardModel) async {

  //   DateTime focusedDay = cardModel.dueDate ?? DateTime.now();
  //   onDaySelected(DateTime day, DateTime focusedDay) {
  //     log(focusedDay.toString());
  //     String dateString = focusedDay.toString().substring(0, 10);
  //     // _dateValue = focusedDay;
  //     dateString =
  //         "${DateFormat("MMM").format(focusedDay)} ${focusedDay.day}, ${focusedDay.year % 100}";
  //     log(dateString);
  //     cardModel.dueDate = focusedDay;

  //     notifyListeners();
  //     Navigator.pop(context);
  //     selectTime(context,focusedDay,cardModel);

  //   }

  //   showDialog(
  //       useSafeArea: false,
  //       context: context,
  //       builder: (context) {
  //         return Center(
  //           child: Material(
  //             color: Colors.transparent,
  //             child: Container(
  //               alignment: Alignment.center,
  //               height: 290,
  //               width: 280,
  //               decoration: const BoxDecoration(
  //                 borderRadius: BorderRadius.all(Radius.circular(10)),
  //                 color: Colors.white,
  //               ),
  //               child: TableCalendar(
  //                 calendarStyle: const CalendarStyle(
  //                     weekendTextStyle: TextStyle(color: Colors.black54),
  //                     selectedDecoration: BoxDecoration(
  //                         color: AppColors.appMainColor,
  //                         borderRadius: BorderRadius.all(Radius.circular(5)))),
  //                 locale: 'en_US',

  //                 selectedDayPredicate: (day) => isSameDay(day, focusedDay),
  //                 focusedDay: focusedDay,
  //                 firstDay: DateTime.now(),
  //                 lastDay: DateTime(2050),
  //                 headerVisible: true,
  //                 calendarFormat: CalendarFormat.month,
  //                 weekendDays: const [DateTime.sunday, 6],
  //                 startingDayOfWeek: StartingDayOfWeek.monday,
  //                 daysOfWeekHeight: 30,
  //                 headerStyle: const HeaderStyle(
  //                     headerMargin: EdgeInsets.all(0),
  //                     headerPadding: EdgeInsets.all(0),
  //                     formatButtonVisible: false,
  //                     titleCentered: true),
  //                 rowHeight: 35,
  //                 onDaySelected: onDaySelected,
  //               ),
  //             ),
  //           ),
  //         );
  //       });
  // }

//  Widget proxyDecorator(Widget? child, int index, Animation<double> animation) {
//     return AnimatedBuilder(
//       animation: animation,
//       builder: (BuildContext context, Widget? child) {
//         final double animValue = Curves.easeInOut.transform(animation.value);
//         final double scale = lerpDouble(1, 1.02, animValue)!;
//         const double rotation = -0.0045;
//         return Transform(
//           transform: Matrix4.identity()
//           ..scale(scale)
//           ..rotateY(rotation),
//           child: child,
//         );
//       },
//       child: child,
//     );
//   }

  // Future<void> removeKeyFromSharedPreferences() async {
  //   log("removeKeyFromSharedPreferences");
  //   SharedPreferences prefs = await SharedPreferences.getInstance();
  //   await prefs.remove(MyAppString.loginScreenTokenSharedPreferencesKey);
  // }

  // navigateToLoginPage(BuildContext context){
  //   // Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context) {
  //   //     return const LoginScreen(dataDetails: MyAppString.success,);
  //   //   })).then((value)=>Navigator.pop(context));
  //   // Future.delayed(Duration.zero,() {WidgetsBinding.instance.addPostFrameCallback((_) {});
  //   WidgetsBinding.instance.addPostFrameCallback((_) {
  //     Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) {
  //         return const LoginScreen(dataDetails: MyAppString.success,);
  //       }));

  //   });
  //     // });
  // }

// showSnackBar(String text,BuildContext context,{Color? c}){

//     ScaffoldMessenger.of(context).removeCurrentSnackBar();
//     ScaffoldMessenger.of(context).showSnackBar(
//      SnackBar(
//       backgroundColor: c??Colors.red,
//           content: Text(text,style: MyAppTextStyles.snackBarTextStyles,),
//           duration: const Duration(seconds: 2),

//           )
//           );
//   }
  logoutSuccessOrNot(BuildContext context) async {
    updateIsVisibleProgressBar(true);
    String result = await ApiHelper.logoutUser();
    debugPrint("Logout Resultasdad => $result");
    if (result == MyAppString.success || result == MyAppString.invalidate) {
      log("Success called");
      _isVisibileProgressBar = false;
      HelperFunction.navigateToLoginPage(context);
      if (result == MyAppString.success) {
        HelperFunction.showSnackBar("Logged Out Successfully", context,
            c: AppColors.successColor);
      } else {
        HelperFunction.showSnackBar("Login Required", context);
      }

      // Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) {
      //   return const LoginScreen(dataDetails: MyAppString.success,);
      // }));
    }
    // else if(result == MyAppString.invalidate){
    //   navigateToLoginPage(context);
    //   // logoutPopup(context,subtext: "Login Required", text: "Your Token expires. Please\nlogin again",icon: Icons.warning,c : AppColors.warningColor);
    // }
    else {
      updateIsVisibleProgressBar(false);
      HelperFunction.showSnackBar(result, context);
      if (Navigator.canPop(context)) {
        Navigator.pop(context);
      }
      // logoutPopup(context,
      //     subtext: "Something went wrong",
      //     text: "Failed to Logout",
      //     icon: Icons.error,
      //     c: Colors.red);
    }
  }

  // showCupertino(BuildContext context){

  //   showDialogPicker(
  //     CupertinoDatePicker(
  //       initialDateTime: DateTime.now(),
  //       // This is called when the user changes the dateTime.
  //       onDateTimeChanged: (DateTime newDateTime) {
  //         debugPrint(newDateTime.toString());
  //         // setState(() => dateTime = newDateTime);
  //       },
  //     ), context
  //   );
  // }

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


  onLogOutBtnClick(BuildContext context) async {
    // removeKeyFromSharedPreferences();
    log("Logged out");

    if (!await NetworkConnections.checkInternetConnectivity()) {
      HelperFunction.noInternetPopup(context);
    } else {
      final bool isApiCallsDataEmpty =
          await AppGlobals.databaseHelper.isApiCallTableEmpty();
      if (isApiCallsDataEmpty) {
        // log("Empty calls");
        showDialog(
            barrierDismissible: false,
            context: context,
            builder: (context) => CustomAnimatedPopup(
                  isPop: false,
                  visible: _isVisibileProgressBar,
                  imgPath: MyAppAssets.logout,
                  text: "Are you sure want to Logout",
                  function: () {
                    // log("Empty Calls Clicked");
                    // navigateToLoginPage(context);

                    // if(Navigator.canPop(context))Navigator.pop(context);
                    logoutSuccessOrNot(context);
                  },
                  color: AppColors.errorColor,
                ));
      } else {
        // log("Non Empty Calls");
        showDialog(
            barrierDismissible: false,
            context: context,
            builder: (context) => SimplePopup(
                  subText: "Warning!",
                  text: "Data not synced properly. Do you\nwant to continue?",
                  function: () async {
                    logoutSuccessOrNot(context);
                    // Navigator.pop(context);
                  },
                  isFunction: true,
                  color: Colors.yellow,
                ));
      }
    }
  }

  // onSuccessLogout(BuildContext context) async {
  //   log("Empty Calls Clicked");
  //   // await logoutUser(context);
  //   // removeKeyFromSharedPreferences();
  //   await AppGlobals.databaseHelper.deleteAllCardModels();
  //   await AppGlobals.databaseHelper.deleteAllApiCallsDb();
  //   // logoutSuccessPopup(context);
  //   // Get.offAll(()=>const LoginScreen());
  //   await ApiHelper.logoutUser();
  //   Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) {
  //     log("Navigation takes place");
  //     return const LoginScreen();
  //   }));
  //   logoutPopup(context);
  // }

  



  markAsDonePopup(BuildContext cntxt, CardModel currentCardModel, int index) {
    return showDialog(
        context: cntxt,
        builder: (context) => CustomAnimatedPopup(
              imgPath: MyAppAssets.done,
              text: "Are you sure to mark as Done",
              subText: "Done",
              color: AppColors.successColor,
              function: () async{
                // log(index.toString());
                await markDoneFunction(currentCardModel,context, index);
                // Navigator.pop(context);
              },
            ));
  }

  // 0. To Do
  // 1. In Progress
  // 2. Done

  // markDoneSuccessPopup(BuildContext context) {
  //   // logoutUser(context);
  //   return showDialog(
  //       context: context,
  //       builder: (context) => SimplePopup(
  //             icon: Icons.cloud_done_sharp,
  //             color: AppColors.successColor,
  //             subText: "Congratulations!",
  //             text: "Task Completed Successfully!",
  //             isFunction: false,
  //             function: () {
  //               Navigator.pop(context);
  //             },
  //           ));
  // }
  updateListWithSnackbar(BuildContext context) async {
    String result = await ApiHelper.getAllUserCards();
    if (result == MyAppString.loginRequired) {
      HelperFunction.showSnackBar("Login required. Please sign in.", context);
      HelperFunction.navigateToLoginPage(context);
    } else if (result != MyAppString.success) {
      HelperFunction.showSnackBar(result, context);
    }
  }

  markDoneFunction(
      CardModel currentCardModel, BuildContext context, int index) async {
    // removeItem(index, currentCardModel);
    currentCardModel.status = AppGlobals.status[2];
    currentCardModel.listName = "done";
    await AppGlobals.databaseHelper.updateCard(currentCardModel);
    Map<String, dynamic> data = {
      "card_id": currentCardModel.id,
      "status": currentCardModel.status,
      "started_at": currentCardModel.startTime?.toIso8601String(),
      "end_time": currentCardModel.endTime?.toIso8601String(),
      "total_working_time": timeToString(currentCardModel.totalWorkingTime ?? 0)
    };
    ApiCallsDbModel apiCallsDbModel = ApiCallsDbModel(
        data: data, type: ApiCallDbHelper.getApiCall(ApiCallsDbType.update));
    await AppGlobals.databaseHelper.insertApiCallsDb(apiCallsDbModel);
    AppGlobals.globalList.removeAt(index);
    // Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>HomeScreen(isApiCall: false,)));
    notifyListeners();
  }

  updateList(BuildContext context) async {
    updateIsVisibleProgressBar(true);
    log("Update list");
    if (AppGlobals.authToken == null) {
      await HelperFunction.navigateToLoginPage(context);
      return;
    }
    bool apiCallsEmpty = await AppGlobals.databaseHelper.isApiCallTableEmpty();
    if (apiCallsEmpty) {
      log("apicalls empty");
      // log("Token Message => ${AppGlobals.authToken}");
      await updateListWithSnackbar(context);
    } else {
      AppGlobals.globalList =
          await AppGlobals.databaseHelper.getAllCardModels();
    }
    _isVisibileProgressBar = false;
    notifyListeners();
  }

  refreshAllTheData(BuildContext context) async {
    updateIsVisibleProgressBar(true);
    log("Refresh Button Called");
    if (AppGlobals.authToken == null) {
      await HelperFunction.navigateToLoginPage(context);
      _isVisibileProgressBar = false;
      return;
    } else if (!await NetworkConnections.checkInternetConnectivity()) {
      _isVisibileProgressBar = false;
      HelperFunction.noInternetPopup(context);
    } else {
      bool apiCallsEmpty =
          await AppGlobals.databaseHelper.isApiCallTableEmpty();
      if (apiCallsEmpty) {
        await AppGlobals.databaseHelper.deleteAllCardModels();
        // await ApiHelper.getAllUserCards();
        await updateListWithSnackbar(context);
        _isVisibileProgressBar = false;
        notifyListeners();
      } else {
        _isVisibileProgressBar = false;
        HelperFunction.showSnackBar(
            "Your data not syced well with the server", context);
      }
    }

    // HelperFunction.navigateToHomePage(context);
    // notifyListeners();
  }

  // markAllCardInactive()async{
  //   List<CardModel> cardList = await AppGlobals.databaseHelper.getAllDoneCards();
  //   log(cardList.length.toString());
  //   for(int i=0;i<cardList.length;i++){
  //     ApiCallsDbModel dataModel = ApiCallsDbModel(cardId: cardList[i].id ,updatedAt: cardList[i].updatedAt,status: AppGlobals.status[0]);
  //     String result = await ApiHelper.updateApi(dataModel,isSave: true);
  //     log("Marking Inactive => $result");
  //   }
  // }
}
