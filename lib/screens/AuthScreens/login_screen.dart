import 'dart:developer';
import 'package:devlog/globals/global.dart';
import 'package:devlog/models/teams_model.dart';
import 'package:devlog/networks/network_connectivity.dart';
import 'package:devlog/providers/home_screen_provider.dart';
import 'package:devlog/screens/HomeScreen/home_screen.dart';
import 'package:devlog/screens/waiting_screen.dart';
import 'package:devlog/shared_prefs/shared_prefs.dart';
import 'package:devlog/utilities/app_assets/app_asset.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:devlog/providers/auth_screen_provider.dart';
import 'package:devlog/utilities/app_colors/app_colors.dart';
import 'package:devlog/utilities/app_buttons/app_buttons.dart';
import 'package:devlog/utilities/app_strings/app_strings.dart';
// import 'package:devlog/utilities/my_app_bars/my_custom_app_bar.dart';
import 'package:devlog/utilities/app_text_fields/auth_text_field.dart';
import 'package:devlog/utilities/app_text_styles/my_app_text_styles.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:window_manager/window_manager.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key, this.dataDetails});
  final String? dataDetails;

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  late AuthScreenProvider authScreenProvider;
  late HomeScreenProvider homeScreenProvider;
  bool isVisible = false;
  late SharedPreferences prefs;

  @override
  void initState()  {
    authScreenProvider = Provider.of<AuthScreenProvider>(context,listen: false);
    homeScreenProvider = Provider.of<HomeScreenProvider>(context,listen: false);
    
    Prefs.removeKeyFromSharedPreferences();
    super.initState();
  }

    @override
  void didChangeDependencies() {
    homeScreenProvider.setCurrTeam(TeamModel(-1, ""));
    if(widget.dataDetails == MyAppString.success) deleteData();
    super.didChangeDependencies();
  }
  deleteData()async{
    await AppGlobals.databaseHelper.deleteAllCardModels();
    await AppGlobals.databaseHelper.deleteAllApiCallsDb();
    await AppGlobals.databaseHelper.deleteAllTeams();
    
  }



  @override
  Widget build(BuildContext context) {
    return Consumer<AuthScreenProvider>(
      builder: (context,authScreenProvider,child) {
        return Scaffold(
          backgroundColor: AppColors.authScreenBgColor,
          // appBar: myCustomAppBar(
          //   context:  context,
          //   title: MyAppString.appTitle
          //   ),
          body: Stack(
            children: [
              
              Container(
                height: 500,
                width: 500,
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    
                    image: AssetImage(
                      MyAppAssets.background,
                      ),
                    fit: BoxFit.cover
                    )),
                child: Center(
                  child: Container(
                    height: 250,
                    width: 300,
                    // margin: const EdgeInsets.all(100),
                    padding: const EdgeInsets.symmetric(horizontal: 16,vertical: 7),
                    decoration: BoxDecoration(
                      border: Border.all(color: AppColors.appMainColor,width: 2),
                      borderRadius: const BorderRadius.all(Radius.circular(16)),
                    color: Colors.white,
                      ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                         Align(
                          alignment: Alignment.center,
                          child: Text("Welcome DevLog!",style: MyAppTextStyles.richMainColorTextStyles,)),
                         const SizedBox(height: 20,),
                         Text("Please Login to Continue",
                         style: MyAppTextStyles.appMainTextStyles12withmainColor,
                         textAlign: TextAlign.left,),
                         const SizedBox(height: 10,),
                        authTextField(
                          mainColor: true,
                          hintText: MyAppString.emailHintText, 
                          controller: authScreenProvider.loginScreenEmailController,
                          ),
                          const SizedBox(height: 10,),
                          authTextField(
                            mainColor: true,
                            hintText: MyAppString.passwordHintText, 
                            controller: authScreenProvider.loginScreenPasswordController,
                            isProtected: true,
                            showVisibilityIcon: true,
                          ),
                          const SizedBox(height: 10,),
                          Align(
                            alignment:Alignment.center,
                  
                          child : myAppButton(
                            width: double.infinity,
                            text: "Login",
                            fun: () async {
                              log("clicked");
                              
                             
                              if(authScreenProvider.checkEmailPasswordValidation()){
                                  String dataEmail = authScreenProvider.loginScreenEmailController.text.trim();
                                  String dataPassword = authScreenProvider.loginScreenPasswordController.text.trim();
                                if(await NetworkConnections.checkInternetConnectivity()){
                                    authScreenProvider.setVisibility(true);
                                  
                                  // ignore: use_build_context_synchronously
                                  authScreenProvider.sendPostDataForGettingToken(dataEmail,dataPassword,context);
                                  
                            
                                 }
                                 else{
                                   log("Hi");
                               
                                  // ignore: use_build_context_synchronously
                                  authScreenProvider.showSnackBar("Internet Not Connected",context);
                                  
                                 }
                                  
                              }else{
                                  
                                authScreenProvider.showSnackBar("Invalid Credentials",context);
                              }
                                authScreenProvider.loginScreenEmailController.text = "";
                                authScreenProvider.loginScreenPasswordController.text = "";
                            },
                            ))
                    
                      ],
                    ),
                  ),
                ),
              ),
              // Visibility(
              //   visible:authScreenProvider.isVisibileProgressBar,
              //   child: const WaitingScreen()),
              Visibility(
                visible: authScreenProvider.isVisibileProgressBar,
                child: Container(
                  height:double.infinity,
                      width: double.infinity,
                      color:AppColors.appMainColor,
                  child:const Center(child: WaitingScreen(),)
                ),
              ),

                Positioned(
                top : 8,
                right: 8,
                child: Tooltip(
                  message: "Quit",
                  decoration: const BoxDecoration(
                    color: AppColors.appMainColor,
                    borderRadius: BorderRadius.all(Radius.circular(8))
                  ),
                  child:  IconButton(
                    icon: const Icon(Icons.exit_to_app,color: Colors.white,size: 25,),
                    onPressed: (){
                      windowManager.destroy();
                    }
                  ),
                )
              )
            ],
          ),
        );
      }
    );
  }
  
 
}