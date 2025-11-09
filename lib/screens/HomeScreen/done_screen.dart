import 'package:devlog/globals/global.dart';
import 'package:devlog/utilities/app_containers/card_container.dart';
import 'package:devlog/utilities/app_containers/done_card.dart';
import 'package:devlog/utilities/app_dialog_box/comment_dialog.dart';
import 'package:devlog/utilities/my_app_bars/my_custom_app_bar.dart';
import 'package:flutter/material.dart';

class DoneMarkList extends StatefulWidget {
  const DoneMarkList({super.key});

  @override
  State<DoneMarkList> createState() => DoneMarkListState();
}

class DoneMarkListState extends State<DoneMarkList> {

  @override
  void initState()  {
    super.initState();
  }

  TextEditingController controller = TextEditingController();




  @override
  Widget build(BuildContext context) {
    return Scaffold(
       appBar: myCustomAppBar(context: context, title: "Completed List",isBackButton: true),
       body: FutureBuilder(
        future: AppGlobals.databaseHelper.getAllDoneCards(),
         builder: (context,snapshot) {
          if(snapshot.connectionState == ConnectionState.waiting){
            return const CircularProgressIndicator();
          }
          else if(snapshot.hasData && AppGlobals.doneList.isEmpty){
            return const Center(child: Text("No data to show"),);
          }
          else if(snapshot.hasData && snapshot.data != null) {
            return ListView.builder(
            itemCount: AppGlobals.doneList.length,
            itemBuilder: (context,index){
              // return doneCard(
              //   title: AppGlobals.doneList[index].title,
              //   cardNumber: AppGlobals.doneList[index].cardNumber,
              //   func: (){
              //     showDialog(
              //       context: context, builder: (context)=>CommentPopup(currCard : AppGlobals.doneList[index],controller : controller, index: index,));
              //   }
              // );

              return CardContainer(currentCardModel: AppGlobals.doneList[index], index: index, isCompleted: true, commentFunction: (){
                  showDialog(
                    context: context, builder: (context)=>CommentPopup(currCard : AppGlobals.doneList[index],controller : controller, index: index,));
                },);
           });
          }
          else {
            return const Center(child: Text("No Cards as Done"),);
          }
         }
       )
    );
  }
}