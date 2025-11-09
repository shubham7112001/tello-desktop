import 'package:devlog/utilities/app_assets/app_asset.dart';
import 'package:devlog/utilities/app_buttons/app_buttons.dart';
import 'package:devlog/utilities/app_colors/app_colors.dart';
import 'package:devlog/utilities/app_text_styles/my_app_text_styles.dart';
import 'package:flutter/material.dart';

class SimplePopup extends StatelessWidget {
  const SimplePopup({super.key,this.function, this.text, this.subText, this.icon, this.color, required this.isFunction, this.useAssets});

  // final String? imgPath;
  final Function()? function;
  final String? text;
  final String? subText;
  final Color? color;
  final bool isFunction;
  final IconData? icon;
  final bool? useAssets;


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
        height: 270,
        width: 270,
        // color: Colors.grey,
        // padding: const EdgeInsets.all(16.0),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
             Container(
              height: 120,
              width: double.infinity,
              decoration:BoxDecoration(
                color: useAssets == true ? Colors.white : color ?? AppColors.warningColor,
                borderRadius: const BorderRadius.only(topLeft:Radius.circular(10),topRight:Radius.circular(10))

              ),
              child: Center(
                 child: useAssets == true 
                 ? SizedBox(
                  height: 120,
                  width: 120,
                   child: Image.asset(MyAppAssets.noInternet),
                 )
                 : Icon(icon ?? Icons.warning_amber_rounded,size: 100,color: Colors.white,),
               ),
             ),
             const SizedBox(height: 10,),
             Text(
              subText??"Warning!",
              textAlign: TextAlign.center,
              style:const TextStyle(fontSize: 16,fontWeight: FontWeight.bold)
            ),
             
             const SizedBox(height: 10,),
             Text(
              text??"Are you sure to Logout",
              textAlign: TextAlign.center,
              style: MyAppTextStyles.appMainTextStyles12
            ),
            const SizedBox(height: 20.0),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                
                myAppButton(
                  text: "Close",
                  color: AppColors.errorColor,
                  width: 100,
                  fun: (){
                    Navigator.pop(context);
                  },
                ),
                if(isFunction==true)myAppButton(
                  text: "Continue",
                  width: 100,
                  fun: () {
                    function!();
                  },
                ),
              ],
            ),
            const SizedBox(height: 10.0),
          ],
        ),
      ),
    );
  }
}