import 'package:devlog/globals/global.dart';
import 'package:devlog/models/teams_model.dart';
import 'package:devlog/providers/home_screen_provider.dart';
import 'package:devlog/providers/logout_provider.dart';
import 'package:devlog/screens/AuthScreens/login_screen.dart';
import 'package:devlog/utilities/app_colors/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class TeamsDropdownMenu extends StatefulWidget {


  const TeamsDropdownMenu({super.key});

  @override
  State<TeamsDropdownMenu> createState() => _TeamsDropdownMenuState();
}

class _TeamsDropdownMenuState extends State<TeamsDropdownMenu> {

  late HomeScreenProvider homeScreenProvider;
  late LogoutProvider logoutProvider;


   rowItem(TeamModel team, Size size) {
    return PopupMenuItem<String>(
      child: SizedBox(
        height: size.height * 0.1,
        width: size.width * 0.3,
        
        child: InkWell(
          hoverColor: Colors.transparent,
          splashColor: Colors.transparent,
          focusColor: Colors.transparent,
          onTap: () {
            Navigator.pop(context);
            homeScreenProvider.setCurrTeam(team);
          },
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              AppGlobals.currTeam == team.id ?  const Icon(
                Icons.check_circle_outline,
                color: Colors.white,
              ): const SizedBox(),
              const SizedBox(width: 5,),
              Align(
                alignment: Alignment.centerLeft,
                child: Container(
                  alignment: Alignment.centerLeft,
                  height: size.height * 0.1 ,
                  width:  size.width * 0.2 - 5,
                    child: Text(team.name ,textAlign: TextAlign.start,style: const TextStyle(color: Colors.white),)),
              )
            ],
          ),
        ),
      ),
    );
  }

  List<PopupMenuItem<String>> teamUI(Size screenSize){
    List<PopupMenuItem<String>> widgetList = [];
    for(var team in AppGlobals.teams){
      widgetList.add(rowItem(team, screenSize,));
    }
    return widgetList;
  }

  @override
  Widget build(BuildContext context) {
    Size screenSize = MediaQuery.of(context).size;
    homeScreenProvider = Provider.of<HomeScreenProvider>(context,listen: false);
    return Material(
                color: Colors.transparent,
                child: SizedBox(
                  height: 40,
                  width: 40,
                  child: PopupMenuButton<String>(
                    icon : const Icon(Icons.group,color: Colors.white,size: 25,),
                    constraints: BoxConstraints(maxWidth: screenSize.width * 0.3),
                    padding: const EdgeInsets.all(0),
                    color: AppColors.ligthBlue,
                    tooltip: "Select team",
                    enabled: true,
                    position: PopupMenuPosition.under,
                    itemBuilder: (BuildContext context) {
                      if(AppGlobals.authToken == null){
                         Navigator.pushReplacement(context, MaterialPageRoute(builder: (_)=>const LoginScreen()));
                         return [
                          
                         ];
                      }
                      else {
                        return teamUI(screenSize);
                      }
                    },
                  ),
                ),
              );
  }
}
