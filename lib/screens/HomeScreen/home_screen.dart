import 'dart:developer';
import 'package:devlog/models/card_model.dart';
import 'package:devlog/models/teams_model.dart';
import 'package:devlog/networks/network_connectivity.dart';
import 'package:devlog/shared_prefs/shared_prefs.dart';
import 'package:devlog/utilities/app_text_styles/my_app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:devlog/globals/global.dart';
import 'package:devlog/api_helper/api_helper.dart';
import 'package:devlog/providers/home_screen_provider.dart';
import 'package:devlog/utilities/app_colors/app_colors.dart';
import 'package:devlog/utilities/app_strings/app_strings.dart';
import 'package:devlog/utilities/app_buttons/app_buttons.dart';
import 'package:devlog/app_background_services.dart/timer_bg.dart';
import 'package:devlog/utilities/app_containers/card_container.dart';
import 'package:devlog/utilities/my_app_bars/my_custom_app_bar.dart';
import 'package:devlog/utilities/utils/custom_progress_indicator.dart';

// ignore: must_be_immutable
class HomeScreen extends StatefulWidget {
   HomeScreen({super.key, required this.isApiCall});
  bool isApiCall;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with WidgetsBindingObserver{

  late HomeScreenProvider homeScreenProvider;
  int serverCheck = 0;


  @override
  void initState(){
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    homeScreenProvider =Provider.of<HomeScreenProvider>(context,listen: false);
    // _initAsync();
    TimerFunctions.startTimer();
    log("userList Length => ${AppGlobals.globalList.length}");
  }

  Future<void> _initAsync() async {
    int? id = await Prefs.getTeam();
    if(id != null && id != -1){
      homeScreenProvider.setCurrTeam(TeamModel(id, ""));
    }else{
      homeScreenProvider.setCurrTeam(TeamModel(AppGlobals.currTeam ?? -1, ""));
    }
  }



  reloadButton(String text){
    log("reload button ");
    return myAppButton( 
      isLoading: homeScreenProvider.isVisibileProgressBar,
      width: MediaQuery.of(context).size.width * 0.4,
      fun: (){
        homeScreenProvider.updateList(context);
      },
      text:text);
  }
    Future getCards()async {

    bool remUpdateApi = await AppGlobals.databaseHelper.isApiCallTableEmpty();
    if(remUpdateApi && await NetworkConnections.checkInternetConnectivity()){
      await ApiHelper.getAllUserCards();
      await _initAsync();
    }
    else{
      AppGlobals.globalList = await AppGlobals.databaseHelper.getAllCardModels();
      if(AppGlobals.globalList.isEmpty) {
         await ApiHelper.getAllUserCards();
        }

      await _initAsync();     
    }
      return AppGlobals.globalList;
    
  }


bool isMatchFilter(CardModel currCard, String filterText){
  return filterText.isEmpty ||
    currCard.boardName?.toLowerCase().contains(filterText) == true ||
    currCard.cardNumber.toString().contains(filterText) ||
    currCard.title?.toLowerCase().contains(filterText) == true ||
    currCard.boardKey?.toLowerCase().contains(filterText) == true ||
    currCard.labels!.any((label) => label.toLowerCase().contains(filterText)) ||
    ('${currCard.boardKey}${currCard.cardNumber}'.toLowerCase().contains(filterText));
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: myCustomAppBar(
        isAction: true,
                isDropDownOptionProvided: true,
                context: context,
               title: MyAppString.appTitle
              ),
              backgroundColor: Colors.white,
      body: Stack(
        children: [
          FutureBuilder(
                future: getCards(),
                builder: (context,snapshot) {
                  
                  return Consumer<HomeScreenProvider>(
                    builder: (context,data,child) {
                    // if(homeScreenProvider.currBoard.id == -1 && AppGlobals.boards.isNotEmpty){
                    //   homeScreenProvider.setCurrBoard(AppGlobals.boards[0]);
                    // }

                    if(snapshot.connectionState == ConnectionState.waiting){
                      return const Center(child: CircularProgressIndicator(color: AppColors.appMainColor,));
                    }
                    else if(snapshot.hasError){
                      return Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              const Center(child: Icon(Icons.refresh,color: Colors.black,size: 40,)),
                              const SizedBox(height: 30,),
                              // if(serverCheck>5)const Text("No data found for users")
                              // else const 
                              const Text("Something went wrong.Please check\nyour connection and try again",textAlign: TextAlign.center,),
                              const SizedBox(height: 50,),
                              reloadButton("Reload")
                            ],
                          ),
                        );
                    }
                
                    else if(snapshot.hasData && AppGlobals.globalList.isNotEmpty){
                      debugPrint(AppGlobals.globalList.length.toString());
                      bool isHavingNoCardInFilter = true;
                        return SizedBox(
                          height: 500,
                          width: 500,
                          child: AppGlobals.teamListMap[homeScreenProvider.currTeam] != 0 ?  ListView.builder(
                          // key: homeScreenProvider.animationKey,
                            shrinkWrap: true,
                            itemCount: AppGlobals.globalList.length,
                            itemBuilder: ((context, index) {
                              String filterText = homeScreenProvider.filterController.text.trim().toLowerCase();
                              CardModel currCard = AppGlobals.globalList[index];
                              Widget container = CardContainer(currentCardModel: currCard, index: index);

                              bool matchesFilter = isMatchFilter(currCard, filterText);
                              bool matchesTeam = currCard.teamId == homeScreenProvider.currTeam;

                                  
                              if(matchesFilter && matchesTeam){
                                isHavingNoCardInFilter = false;
                                return container;
                              }
                               else if(index == AppGlobals.globalList.length - 1 && isHavingNoCardInFilter){
                                return const SizedBox(
                                  height: 400,
                                  width: 500,
                                  child: Center(child: Text("No filter cards..."),),
                                );
                              } else {
                              return const SizedBox();
                              }
                            
                          }),) : const Center(child: Text("No cards available in current team"),),
                        );
                      // }
                        
                    }
                      else{
                        return Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                            if( snapshot.connectionState == ConnectionState.waiting)customIndicator()
                            else const Center(child: Icon(Icons.refresh,color: AppColors.appMainColor,size: 40,)),
                            const SizedBox(height: 50,),
                            // if(snapshot.connectionState == ConnectionState.waiting)const Text("Waiting...")
                            const Text("You have no cards for working",textAlign: TextAlign.center,),
                            const SizedBox(height: 30,),
                            reloadButton("Reload")
                          ]),
                        );
                      }
                    }
                  );
                }
              ),

              Consumer<HomeScreenProvider>(
                builder: (context,provider,snapshot) {
                  return Visibility(
                    maintainAnimation: true,
                    maintainState: true,
                    visible: provider.isVisibileProgressBar,
                    child: Container(
                      height: double.infinity,
                      width: double.infinity,
                      color: AppColors.appMainColor.withAlpha(100),
                      child: const  Center(
                        child:  SizedBox(
                          height: 50,
                          width: 50,
                          child: CircularProgressIndicator(color: AppColors.appMainColor,strokeWidth: 5,)),
                      ),
                    )
                    );
                }
              )
        

        ],
      ),
          floatingActionButton: SizedBox(
            height: 40,
            width: 40,
            child: FloatingActionButton(
              backgroundColor: AppColors.appMainColor,
              tooltip: MyAppString.refresh,
              onPressed: () {
                homeScreenProvider.isVisibileProgressBar 
                ? null
                : homeScreenProvider.refreshAllTheData(context);
              },
              foregroundColor: Colors.white,
              child: const Icon(Icons.refresh),
            ),
          ),
    );
  }

}
