// import 'package:devlog/utilities/app_assets/app_asset.dart';
import 'dart:developer';

import 'package:devlog/screens/waiting_screen.dart';
import 'package:devlog/utilities/app_buttons/app_buttons.dart';
import 'package:devlog/utilities/app_colors/app_colors.dart';
import 'package:devlog/utilities/app_text_styles/my_app_text_styles.dart';
import 'package:flutter/material.dart';

class CustomDialog extends StatelessWidget {
  const CustomDialog({required this.text, this.subText,required this.fun, super.key});
  final String text;
  final String? subText;
  final Function()? fun;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.0),
      ),
      elevation: 0.0,
      backgroundColor: Colors.transparent,
      child: dialogContent(context),
    );
  }

  Widget dialogContent(BuildContext context) {
    return Container(
      height: 108,
      width: 250,
      // color: Colors.grey,
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.0),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
           Text(
            text,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 16.0),
          ),
          const SizedBox(height: 20.0),
          Align(
            alignment: Alignment.bottomRight,
            child: TextButton(
              onPressed: fun ?? (){Navigator.pop(context);},
              child:  Text(subText??"Close"),
            ),
          ),
        ],
      ),
    );
  }
}

class CustomAnimatedPopup extends StatelessWidget {
  const CustomAnimatedPopup({required this.text, this.subText, this.function, super.key, this.btnWidth, required this.imgPath, this.color, this.isButton, this.visible = false,this.isPop = true});
  final String imgPath;
  final String text;
  final String? subText;
  final double? btnWidth;
  final Function()? function;
  final Color? color;
  final bool? isButton;
  final bool visible;
  final bool isPop;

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
    return ScaleTransition(
      scale: CurvedAnimation(
        parent: ModalRoute.of(context)!.animation!,
        curve: Curves.easeInOutBack,
      ),
      child: Container(
        height: 300,
        width: 250,
        // color: Colors.grey,
        padding: const EdgeInsets.all(16.0),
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
                  decoration:  BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(imgPath),
                      fit: BoxFit.cover)
                  ),
                 ),
                 const SizedBox(height: 8,),
                 Text(
                  text,
                  textAlign: TextAlign.center,
                  style: MyAppTextStyles.simpleTextStyles
                ),
                const SizedBox(height: 8.0),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    
                    myAppButton(
                      color: color,
                      fun: (){
                        log("Button Cliecked");
                        function!();
                        if(isPop)Navigator.pop(context);
                      },
                      text: subText??"Logout"
                    ),
            
                    myAppButton(
                      text: "Exit",
                      width: btnWidth,
                      color: AppColors.appMainColor,
                      fun: (){
                        Navigator.pop(context);
                      }
                    ),
                  ],
                ),
              ],
            ),
            // Visibility(
            //     visible: visible,
            //     child: Container(
            //       height:double.infinity,
            //           width: double.infinity,
            //           color:AppColors.appMainColor,
            //       child:const Center(child: WaitingScreen(),)
            //     ),
            //   )

          ],
        ),
      ),
    );
  }
}


