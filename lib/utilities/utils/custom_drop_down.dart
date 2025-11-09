import 'package:devlog/globals/global.dart';
import 'package:devlog/providers/home_screen_provider.dart';
import 'package:devlog/providers/logout_provider.dart';
import 'package:devlog/screens/AuthScreens/login_screen.dart';
import 'package:devlog/screens/HomeScreen/done_screen.dart';
import 'package:devlog/utilities/app_colors/app_colors.dart';
import 'package:devlog/utilities/app_dialog_box/simple_dialog.dart';
import 'package:devlog/utilities/utils/helper_function.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:window_manager/window_manager.dart';

class CustomDropdownMenu extends StatefulWidget {


  const CustomDropdownMenu({super.key});

  @override
  State<CustomDropdownMenu> createState() => _CustomDropdownMenuState();
}

class _CustomDropdownMenuState extends State<CustomDropdownMenu> {

  late HomeScreenProvider homeScreenProvider;
  late LogoutProvider logoutProvider;


   rowItem(IconData icon, String text, Size size, Function() function) {
    return PopupMenuItem<String>(
      child: SizedBox(
        // duration: duration,
        // height: homeScreenProvider.isShowDropDown? size.height * 0.1 : 0,
        // width: homeScreenProvider.isShowDropDown ? size.width * 0.4 : 0 ,
        height: size.height * 0.1,
        width: size.width * 0.3,
        
        child: InkWell(
          // hoverColor: AppColors.appMainColor.withOpacity(0.1),
          hoverColor: Colors.transparent,
          splashColor: Colors.transparent,
          focusColor: Colors.transparent,
          onTap: () {
            Navigator.pop(context);
            function();
            // homeScreenProvider.updateIsShowDropDown(false);
          },
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Icon(
                icon,
                color: AppColors.appMainColor,
              ),
              const SizedBox(width: 5,),
              Align(
                alignment: Alignment.centerRight,
                child: Container(
                  // duration: duration,
                  alignment: Alignment.centerLeft,
                  height: size.height * 0.1 ,
                  width:  size.width * 0.2 - 5,
      
                  // padding: EdgeInsets.symmetric(vertical: size.height * 0.03),
                  child: Text(text,textAlign: TextAlign.start,style: const TextStyle(color: AppColors.appMainColor),)),
              )
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    Size screenSize = MediaQuery.of(context).size;
    // final HomeScreenProvider provider = Provider.of<HomeScreenProvider>(context,listen: false);
    final  logoutProvider = Provider.of<LogoutProvider>(context,listen: false);
    return Material(
                color: Colors.transparent,
                child: SizedBox(
                  height: 40,
                  width: 40,
                  child: PopupMenuButton<String>(
                    icon : const Icon(Icons.expand_circle_down_sharp,color: Colors.white,size: 40,),
                    constraints: BoxConstraints(maxWidth: screenSize.width * 0.3),
                    padding: const EdgeInsets.all(0),
                    color: Colors.white,
                    tooltip: "",
                    enabled: true,
                    position: PopupMenuPosition.under,
                    itemBuilder: (BuildContext context) {
                      if(AppGlobals.authToken == null){
                         Navigator.pushReplacement(context, MaterialPageRoute(builder: (_)=>const LoginScreen()));
                         return [];
                      }
                      else {
                        return [
                        // rowItem(Icons.person, "Profile", screenSize, () {
                        //   Navigator.push(context, MaterialPageRoute(builder: (context) => const ProfileScreen()));
                        // }),
                        rowItem(Icons.done, "Completed", screenSize, () {
                          Navigator.push(context, MaterialPageRoute(builder: (context) => const DoneMarkList()));
                          
                        }),
                        rowItem(Icons.logout, "Logout", screenSize, () {
                          logoutProvider.onLogOutBtnClick(context);
                          // HelperFunction.logoutPopup(context);
                        }),
                        rowItem(Icons.exit_to_app, "Quit", screenSize, () {
                          HelperFunction.showAlertDialog(context,"Quit", "Are you sure want to quit", (){
                            windowManager.destroy();
                          });
                        })
                      ];
                      }
                    },
                  ),
                ),
              );
  }
}
