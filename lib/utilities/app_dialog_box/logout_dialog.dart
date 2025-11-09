// ignore_for_file: must_be_immutable

import 'dart:developer';

import 'package:devlog/providers/logout_provider.dart';
import 'package:devlog/utilities/app_assets/app_asset.dart';
import 'package:devlog/utilities/app_buttons/app_buttons.dart';
import 'package:devlog/utilities/app_colors/app_colors.dart';
import 'package:devlog/utilities/app_containers/loading_container_dialog.dart';
import 'package:devlog/utilities/app_text_styles/my_app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class LogoutDialog extends StatelessWidget {
   LogoutDialog({super.key});

  late LogoutProvider logoutProvider;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      elevation: 2.0,
      backgroundColor: Colors.transparent,
      child: dialogContent(context),
    );
  }

  Widget dialogContent(BuildContext context) {
    logoutProvider = Provider.of<LogoutProvider>(context,listen:false);
    return ScaleTransition(
      scale: CurvedAnimation(
        parent: ModalRoute.of(context)!.animation!,
        curve: Curves.easeInOutBack,
      ),
      child: Consumer<LogoutProvider>(
        builder: (context,logoutProvider,child) {
          return Container(
            height: 300,
            width: 250,
            padding: logoutProvider.isProgressBar ? const EdgeInsets.all(0) : const EdgeInsets.all(16.0),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Stack(
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                     Container(
                      height: 200,
                      width: 250,
                      decoration:  const BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage(MyAppAssets.logout),
                          fit: BoxFit.cover)
                      ),
                     ),
                     const SizedBox(height: 8,),
                     Text(
                      "Are you sure want to Logout",
                      textAlign: TextAlign.center,
                      style: MyAppTextStyles.simpleTextStyles
                    ),
                    const SizedBox(height: 8.0),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        
                        myAppButton(
                          color: AppColors.errorColor,
                          fun: (){
                            logoutProvider.logoutSuccessOrNot(context);
                          },
                          text: "Logout"
                        ),
                
                        myAppButton(
                          text: "Exit",
                          color: AppColors.appMainColor,
                          fun: (){
                            Navigator.pop(context);
                          }
                        ),
                      ],
                    ),
                  ],
                ),
                Visibility(
                  visible: logoutProvider.isProgressBar,
                  child: const Center(
                    child: LoadingDialogContainer(
                      height: double.infinity,
                      width: double.infinity, 
                    ),
                  ),
                )
          
              ],
            ),
          );
        }
      ),
    );
  }
}