// ignore_for_file: use_build_context_synchronously

import 'dart:developer';

import 'package:devlog/api_helper/api_main.dart';
import 'package:devlog/globals/api_type.dart';
import 'package:devlog/globals/global.dart';
import 'package:devlog/models/api_response.dart';
import 'package:devlog/models/login_model.dart';
import 'package:devlog/screens/HomeScreen/home_screen.dart';
import 'package:devlog/shared_prefs/shared_prefs.dart';
import 'package:devlog/utilities/app_strings/app_strings.dart';
import 'package:devlog/utilities/app_text_styles/my_app_text_styles.dart';
import 'package:devlog/utilities/app_url_strings/url_string.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';



class AuthScreenProvider extends ChangeNotifier{
  final TextEditingController _loginScreenEmailController = TextEditingController();
  final TextEditingController _loginScreenPasswordController = TextEditingController();
   final String _statusMessage  = "start";
   String _loginErrorMessage = "";
   final bool _goToNextScreen = false;
   bool _showErrorMessage = false;
   bool _isVisibileProgressBar = false;

  get loginScreenEmailController => _loginScreenEmailController;
  get loginScreenPasswordController => _loginScreenPasswordController;
  get statusMessage => _statusMessage;
  get loginErrorMessage => _loginErrorMessage;
  get showErrorMessage => _showErrorMessage;
  get goToNextScreen => _goToNextScreen;
  get isVisibileProgressBar => _isVisibileProgressBar;

  setVisibility(bool val){
    _isVisibileProgressBar = val;
    notifyListeners();
  }

 


 

  setTokenKeyToTheSharedPreferences(String key, String token,String email)async{
    SharedPreferences prefs = await SharedPreferences.getInstance();
    AppGlobals.authToken = token;
    AppGlobals.email = email;
    prefs.setString(key, token);
    prefs.setString(MyAppString.email,email);
  }
  // getTokenKeyTFromSharedPreferences(String key)async{
  //   SharedPreferences prefs = await SharedPreferences.getInstance();
  //   prefs.getString(key);
  // }
  removeTokenFromSharedPreferences(String key,String email) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.remove(key);
    await prefs.remove(email);
    await Prefs.deleteTeam();
  }



  bool checkEmailPasswordValidation(){
    log("CheckEmailPasswordValidation");
    bool check =  RegExp(r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+")
      .hasMatch(_loginScreenEmailController.text.trim()) && _loginScreenPasswordController.text.isNotEmpty;
      log(check.toString());
      if(!check){
        
         _loginErrorMessage = "Inalid Credentials";
         _showErrorMessage = true;
         log(_loginErrorMessage);
      }
      notifyListeners();

      return check;
  }

   showSnackBar(String text,BuildContext context,{Color? c}){

    ScaffoldMessenger.of(context).removeCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
     SnackBar(
      backgroundColor: c??Colors.red,
          content: Text(text,style: MyAppTextStyles.snackBarTextStyles,),
          duration: const Duration(seconds: 2),
        
          )
          );
  }

  goToHomeScreen(BuildContext context, bool callApi){
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=> HomeScreen(isApiCall: callApi,)));
  }

  showSnackBarAfterRequest( String text,BuildContext context){
    showSnackBar(text, context);
    setVisibility(false);
  }



// Future sendPostDataForGettingToken(String email,String password,BuildContext context) async {
//   setVisibility(true);
//     try {

//       final response = await Dio().post(
//         MyAppUrlString.postLoginUrl,
//         data:  {
//         'email': email,
//         'password': password,
//       },
//         options: Options(
//           sendTimeout: const Duration(seconds: 5),
//           receiveTimeout: const Duration(seconds: 5),
//           contentType: 'application/json', 
//         ),
//       ).timeout(const Duration(seconds: 30));
//       if(response.statusCode == 200){
        
//         if(response.data["status"] == "success"){
//           log(response.data.toString());
//           log(_statusMessage = "All Well");
//           // ignore: use_build_context_synchronously
//           await showSnackBar("Success", context,c: Colors.green);
//           await setTokenKeyToTheSharedPreferences(MyAppString.loginScreenTokenSharedPreferencesKey, response.data['token']);

//           // ignore: use_build_context_synchronously
//           goToHomeScreen(context,true);
//           // notifyListeners();
        
//         }
//         if(response.data["status"] == "fail"){
//           log(_statusMessage = "Status 200 Fail");
//           // ignore: use_build_context_synchronously
//           showSnackBar("Either Email or Password is incorrect", context);
//           Prefs.removeKeyFromSharedPreferences();
//         }
//       } 
//       else if(response.statusCode == 404) {
//          // ignore: use_build_context_synchronously
//          showSnackBarAfterRequest("Page Not Found", context);
//       }
//       else if(response.statusCode == 408 || response.statusCode == 405) {
//          // ignore: use_build_context_synchronously
//          showSnackBarAfterRequest("Request Time Out", context);
//       }
//       else{
//         // ignore: use_build_context_synchronously
//         showSnackBarAfterRequest("Something Went Wrong", context);
//       }

//       // // Handle the response as needed
//       // log(response.statusCode.toString());
//       // log(response.data.toString());
//     } catch (error) {
//       // Handle errors
//       log('Error: $error');
//       // ignore: use_build_context_synchronously
//       showSnackBarAfterRequest("Request Timed Out in catch", context);
//     }
//     setVisibility(false);
//     notifyListeners();
//   }

  Future sendPostDataForGettingToken(String email,String password,BuildContext context) async {
    setVisibility(true);
    var data =  {
      'email': email,
      'password': password,
    };

    ApiResponse apiResponse = await MainApiHelper.apiCall(
      url: MyAppUrlString.postLoginUrl,
      data: data,
      apiType: ApiType.post.method
    );

    log(apiResponse.toString());

    if(apiResponse.data != null){
      LoginModel loginModel = LoginModel.fromJson(apiResponse.data);
      loginModel.status == MyAppString.success
        ?{
          await showSnackBar(loginModel.message!, context,c: Colors.green),
          await setTokenKeyToTheSharedPreferences(MyAppString.loginScreenTokenSharedPreferencesKey, loginModel.token!,email),
          debugPrint("Token: ${loginModel.token!}"),

          goToHomeScreen(context,true)
        }
        :{
          showSnackBar(loginModel.message!, context),
          Prefs.removeKeyFromSharedPreferences(),
        };

        setVisibility(false);
        
    }
    else{
      setVisibility(false);
      showSnackBar(apiResponse.error!.message,context);
    }
  }

}