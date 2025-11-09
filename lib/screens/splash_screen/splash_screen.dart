import 'dart:developer';
import 'package:devlog/shared_prefs/shared_prefs.dart';
import 'package:flutter/material.dart';
import 'package:devlog/globals/global.dart';
// import 'package:devlog/api_helper/api_helper.dart';
import 'package:devlog/screens/HomeScreen/home_screen.dart';
import 'package:devlog/utilities/app_assets/app_asset.dart';
import 'package:devlog/screens/AuthScreens/login_screen.dart';

class SplashScreen extends StatefulWidget {
  final int windowID;
  const SplashScreen({super.key, required this.windowID});

  @override
  // ignore: library_private_types_in_public_api
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  // late  SharedPreferences prefs; 

  // setPrefs()async {
  //   prefs = await SharedPreferences.getInstance();

  // }
  @override
  void initState()  {
    super.initState();
    // setPrefs();
        
  }

  @override
  void didChangeDependencies() {

    super.didChangeDependencies();
  }


  Future getCards()async {
    await Prefs.getToken();
    debugPrint("Token => ${AppGlobals.authToken}");
    return AppGlobals.authToken;
  }

  //  _navigateToHome() async {
  //   AppGlobals.authToken = prefs.getString(MyAppString.loginScreenTokenSharedPreferencesKey);
  //   log("Token => ${AppGlobals.authToken}");
  //   AppGlobals.globalList = await AppGlobals.databaseHelper.getAllCardModels();
  //   log("token ke abbad");
  //   Navigator.pushReplacement(context, MaterialPageRoute(builder: (context){
  //     if(prefs.getString(MyAppString.loginScreenTokenSharedPreferencesKey) == null){
  //       if (Navigator.canPop(context)) {
  //         Navigator.pop(context);
  //       }
  //       return const  LoginScreen();
  //     }
  //     else {
  //       if (Navigator.canPop(context)) {
  //         Navigator.pop(context); 
  //       }
  //       return  HomeScreen(isApiCall: false);
  //     }
  //   }));
  // }

  _navigateToHome() async {
    
  // AppGlobals.globalList = await AppGlobals.databaseHelper.getAllCardModels();
  // log("token ke abbad");

  // if (prefs.getString(MyAppString.loginScreenTokenSharedPreferencesKey) == null) {
  //   Get.off( () => const LoginScreen());
  // } else {
  //   Get.off(() => HomeScreen(isApiCall: false));
  // }

   Future.delayed(Duration.zero,(){

    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context){
      if(AppGlobals.authToken == null){
        // if (Navigator.canPop(context)) {
        //   Navigator.pop(context);
        // }
        return const  LoginScreen();
      }
      else {
        // if (Navigator.canPop(context)) {
        //   Navigator.pop(context); 
        // }
        return  HomeScreen(isApiCall: false);
      }
    }));
   });
}


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, 
      body: Center(
        child: FutureBuilder(
          //  future:  ApiHelper.getAllUserCards(),
          future: getCards(),
          builder: (context,snapshot) {
            Future.delayed(Duration.zero,(){
              _navigateToHome();
            });
          
            return Container(
              height: 500,
              width: 500,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(MyAppAssets.splashScreen,
                  ),
                  fit: BoxFit.cover)),
                  child: Container(),
            );
          },
        )
      ),
    );
  }
}
