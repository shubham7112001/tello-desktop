// ignore_for_file: use_build_context_synchronously
import 'dart:developer';
import 'package:devlog/globals/api_type.dart';
import 'package:devlog/globals/global.dart';
import 'package:devlog/models/api_calls_store.dart';
import 'package:devlog/models/card_model.dart';
import 'package:devlog/providers/comment_provider.dart';
import 'package:devlog/providers/home_screen_provider.dart';
import 'package:devlog/screens/HomeScreen/home_screen.dart';
import 'package:devlog/screens/waiting_screen.dart';
import 'package:devlog/utilities/app_containers/loading_container_dialog.dart';
import 'package:devlog/utilities/utils/custom_progress_indicator.dart';
import 'package:flutter/material.dart';
import 'package:devlog/api_helper/api_helper.dart';
import 'package:devlog/utilities/app_colors/app_colors.dart';
import 'package:devlog/utilities/app_strings/app_strings.dart';
import 'package:devlog/utilities/app_buttons/app_buttons.dart';
import 'package:devlog/utilities/app_text_styles/my_app_text_styles.dart';
import 'package:provider/provider.dart';

// ignore: must_be_immutable
class CommentPopup extends StatelessWidget {
   CommentPopup({super.key,this.function, required this.controller, required this.currCard, required this.index, this.isCompleted = false});
  bool? isCompleted;
  final CardModel currCard;
  final int index;
  final Function()? function;
  final TextEditingController controller;


  late CommentProvider commentProvider;
  late HomeScreenProvider homeScreenProvider;

  showSnack(String message,bool isError,BuildContext context){
    ScaffoldMessenger.of(context).removeCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message),backgroundColor: isError ?  AppColors.errorColor : AppColors.successColor,));
    removeCommentAfterDelay(context);
  }

      addComment(BuildContext context,)async{
         commentProvider = Provider.of<CommentProvider>(context, listen:  false);
         homeScreenProvider = Provider.of<HomeScreenProvider>(context, listen: false);
        commentProvider.updateIsProgressBar(true);
        // if(controller.text.trim().isEmpty){
        //     showSnack("No Comment Added",true,context);
          
        // }
        // else{
          // String result  = await ApiHelper.addComment(cardId,controller.text.trim());
          if(controller.text.isNotEmpty){
            Map<String, dynamic> data = {
              "card_id" : currCard.id,
              "comment" : controller.text.trim(),
              "updated_at" : DateTime.now().toIso8601String()
            };
            
            ApiCallsDbModel apiCallsDbModel = ApiCallsDbModel(data: data, type: ApiCallDbHelper.getApiCall(ApiCallsDbType.comment));
            await AppGlobals.databaseHelper.insertApiCallsDb(apiCallsDbModel);
            controller.clear();
            showSnack("Comment Added Successfully", false, context);
            }
          if(isCompleted!){
            homeScreenProvider.markDoneFunction(currCard, context, index);
          }
          Navigator.pop(context);
      }

      removeCommentAfterDelay(BuildContext context){
        Future.delayed(const Duration(milliseconds: 5),(){
          // Navigator.pop(context);
          commentProvider.updateIsProgressBar(false);
        });
      }



  @override
  Widget build(BuildContext context) {
      final dialogContext = context;
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      elevation: 2.0,
      insetAnimationDuration: const Duration(milliseconds: 10000),
      backgroundColor: Colors.transparent,
      
      child: dialogContent(dialogContext),
    );
  }

  Widget dialogContent(BuildContext context) {
    commentProvider = Provider.of<CommentProvider>(context, listen:  false);
    homeScreenProvider = Provider.of<HomeScreenProvider>(context, listen:  false);

    return ScaleTransition(
      scale: CurvedAnimation(
        parent: ModalRoute.of(context)!.animation!,
        curve: Curves.easeInOutBack,
      ),
      child: Container(
        height: 400,
        width: 400,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Consumer<CommentProvider>(
          builder: (context,commentProvider,child) {
            return Stack(
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                     Align(
                      alignment: Alignment.center,
                      child: Text("Add Comment",style: MyAppTextStyles.richMainColorTextStyles,)),
                     Container(
                      height: 250,
                      width: 400,
                      margin: const EdgeInsets.symmetric(horizontal: 20,vertical: 10),
                      padding: const EdgeInsets.only(top: 5,bottom: 10,left: 10, right: 10),
                      decoration: BoxDecoration(
                        border: Border.all(color: AppColors.appMainColor.withAlpha(100),width: 2),
                        borderRadius: const BorderRadius.all(Radius.circular(5)),
                        // color: AppColors.appMainColor.withAlpha(100),
                      ),
                      child:TextField(
                        style: MyAppTextStyles.textFieldTextStyles,
                        cursorHeight: 14,
                        maxLines: 20,
                        // textAlignVertical: TextAlignVertical.bottom,
                        controller: controller,
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          errorBorder: InputBorder.none,
                          focusedErrorBorder: InputBorder.none,
                          disabledBorder: InputBorder.none,
                          enabledBorder: InputBorder.none,
                          hintText: 'Add your comment here...',
                          hintStyle: MyAppTextStyles.hintTextStyles
                          // border: OutlineInputBorder(),
                        ),
                      ),
                     ),
                     Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                       children: [
                        myAppButton(
                          text: "Close",
                          fun: (){
                            Navigator.pop(context);
                            
                          },
                          width: 150,
                        color: Colors.red),
                         myAppButton(
                          color: AppColors.successColor,
                           text: "Mark Done",
                           width: 150,
                           fun: ()async{
                            //  Navigator.pop(context);
                            // commentProvider.updateIsProgressBar(true);
                             await addComment(context);
                           }
                         ),
                       ],
                     ),
                     
                  ],
                ),

                // if (commentProvider.isProgressBar)
                  // const Positioned.fill(
                  //  Container(
                  //   color: Colors.green,
                  //     height: double.infinity,
                  //     width: double.infinity,
                  //     child: WaitingScreen()),
            
                // Visibility(
                //   visible: commentProvider.isProgressBar,
                //   child: const LoadingDialogContainer()
                // )
              ],
            );
          }
        ),
      ),
    );
  }
}