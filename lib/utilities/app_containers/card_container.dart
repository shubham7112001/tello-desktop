import 'dart:convert';
import 'package:devlog/globals/global.dart';
import 'package:devlog/providers/activation_time_provider.dart';
import 'package:devlog/providers/due_date_provider.dart';
import 'package:devlog/providers/hovering_provider.dart';
import 'package:devlog/providers/labels_provider.dart';
import 'package:devlog/utilities/app_buttons/app_buttons.dart';
import 'package:devlog/utilities/app_containers/global_chip.dart';
import 'package:devlog/utilities/app_dialog_box/comment_dialog.dart';
import 'package:desktop_multi_window/desktop_multi_window.dart';
import 'package:devlog/utilities/app_url_strings/url_string.dart';
import 'package:devlog/utilities/utils/activation_time_ui.dart';
import 'package:devlog/utilities/utils/due_date_ui.dart';
import 'package:devlog/utilities/utils/helper_function.dart';
import 'package:devlog/utilities/utils/labels_display.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:devlog/models/card_model.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:devlog/providers/home_screen_provider.dart';
import 'package:devlog/utilities/app_colors/app_colors.dart';
import 'package:devlog/utilities/app_text_styles/my_app_text_styles.dart';

class CardContainer extends StatefulWidget {
  final CardModel currentCardModel;
  final int index;
  final Color? c;
  final bool? isCompleted;
  final VoidCallback? commentFunction;

  const CardContainer({
    Key? key,
    required this.currentCardModel,
    required this.index,
    this.c,
    this.isCompleted,
    this.commentFunction
  }) : super(key: key);

  @override
  // ignore: library_private_types_in_public_api
  _CardContainerState createState() => _CardContainerState();
}

class _CardContainerState extends State<CardContainer> {

  late HomeScreenProvider homeScreenProvider;
  late HoveringProvider hoveringProvider;
  late DueDateProvider dueDateProvider;
  late ActivationTimeProvider activationTimeProvider;
  final status = ['0','1'];

  @override
  void initState() {
    super.initState();
    homeScreenProvider =Provider.of<HomeScreenProvider>(context,listen: false);
    dueDateProvider =Provider.of<DueDateProvider>(context,listen: false);
    activationTimeProvider =Provider.of<ActivationTimeProvider>(context,listen: false);
    if(widget.currentCardModel.status == AppGlobals.status[1]){
       activationTimeProvider.startWorkingTimer(widget.currentCardModel, DateTime.now(), isLaunchView: true);
    }
    
  }

  iconStack(){
    return Container(
      height: 24,
      width:24,
      decoration: BoxDecoration(
          color: widget.currentCardModel.status == AppGlobals.status[1] && widget.index ==0 ? AppColors.successColor : AppColors.appMainColor,
          borderRadius:
              const BorderRadius.all(Radius.circular(12))),
      child: Center(
        child: Icon(
          widget.currentCardModel.status == AppGlobals.status[1] && widget.index ==0 ? Icons.pause  : Icons.play_arrow,
          size: 16,
          color: Colors.white,
        ),
      ),
    );
  }

  Widget buildHoverText({
    required String text,
    required String url
  }) {

    return MouseRegion(
      onEnter: (_) => hoveringProvider.setHovering(true),
      onExit: (_) => hoveringProvider.setHovering(false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: (){
          launchUrl(Uri.parse(url));
        },
        child: Text(
          text,
          style: TextStyle(
            color: hoveringProvider.isHovering ? Colors.blue : Colors.black,
            decoration: hoveringProvider.isHovering
                ? TextDecoration.underline
                : TextDecoration.none,
          ),
        ),
      ),
    );
  }


      // iconStack() {
      //   return SizedBox(
      //     height: 30,
      //     width: 30,
      //     child: Stack(
      //       children: [
      //         Align(
      //           alignment: Alignment.center,
      //           child: Container(
      //             height: 15,
      //             decoration: BoxDecoration(
      //                 color: widget.currentCardModel.status==1 && widget.index ==0
      //                     ? Colors.green.withOpacity(0.4)
      //                     : Colors.red.withOpacity(0.4),
      //                 borderRadius: const BorderRadius.all(Radius.circular(7.5))),
      //           ),
      //         ),
      //         Align(
      //           alignment:
      //             widget.currentCardModel.status==1 && widget.index ==0 ? Alignment.centerRight : Alignment.centerLeft,
      //           child: Container(
      //             height: 20,
      //             width: 20,
      //             decoration: BoxDecoration(
      //                 color: widget.currentCardModel.status==1 && widget.index ==0 ? Colors.green.withOpacity(0.6) : Colors.red.withOpacity(0.6),
      //                 borderRadius:
      //                     const BorderRadius.all(Radius.circular(10))),
      //             child: Center(
      //               child: Icon(
      //                 widget.currentCardModel.status==1 && widget.index ==0 ? Icons.remove : Icons.pause,
      //                 size: 12,
      //                 color: Colors.white,
      //               ),
      //             ),
      //           ),
      //         )
      //       ],
      //     ),
      //   );
      // }

    // List<Widget> labelsContainer() {
    //   // List<dynamic> labelList = jsonDecode(jsonDecode(jsonDecode(widget.currentCardModel.labels??"[]")));
    //   List<dynamic> labelList = MyJsonFunction.toList(widget.currentCardModel.labels??"[]");
    //   if (labelList.isNotEmpty) {
    //     return labelList.cast<String>().map((e) {
    //       return Container(
    //         margin: const EdgeInsets.all(3),
    //         padding: const EdgeInsets.all(3),
    //         decoration: BoxDecoration(
    //         color: Colors.white,
    //         borderRadius: const BorderRadius.all(Radius.circular(5)),
    //         boxShadow: [
    //       BoxShadow(
    //         color: Colors.grey.withOpacity(0.5),
    //         spreadRadius: 0.1,
    //         blurRadius:0.1,
    //         offset: const Offset(0, 2),
    //         ),
    //         ]
    //       ),
    //         child: Text(
    //           e,
    //           style: MyAppTextStyles.appMainTextStyles10black,
    //         ),
    //       );
    //     }).toList();
    //   } else {
    //     return [];
    //   }
    // }

    // generateMemberCards(){
    //    return AvatarStack(
    //   fit: StackFit.loose,
    //   itemCount: 5,
    //   itemBuilder: (context, index) {
    //     return Positioned(
    //       left: index * 20.0,
    //       child: AvatarStackItem(
    //         imageUrl: 'https://via.placeholder.com/150',
    //         name: 'Name $index',
    //         borderColor: Colors.blue,
    //         borderSize: 2,
    //         avatarMaxRadius: 30,
    //         maxLabelLines: 1,
    //       ),
    //     );
    //   },
    // );
    // }


      // List<Widget> ownerInitials() {
      //   List<dynamic> memberList = MyJsonFunction.toList(widget.currentCardModel.users??"[]");
      //     if (memberList.isNotEmpty) {
      //       return memberList.cast<String>().map((member) {
      //         List<String> names = member.split(" ");
      //       String initials = '';

      //       for (String name in names) {
      //         if (name.isNotEmpty) {
      //           initials += name[0].toUpperCase();
      //         }
      //       }
      //       if(initials.length != 2){
      //         if(initials.length == 1){
      //           initials += initials;
      //         }
      //         else if(initials.isNotEmpty){
      //           String owner = initials[0]+initials[initials.length-1];
      //           initials = owner;
      //         }
      //       }

      //         return Container(
      //           margin: const EdgeInsets.only(right: 5),
      //           padding: const EdgeInsets.all(5),
      //           decoration:  BoxDecoration(
      //             shape: BoxShape.circle,
      //             color: OwnerInitialColor.ownerInitialMap[initials]??Colors.red,
      //           ),
      //           child: Text(
      //             initials,
      //             style: MyAppTextStyles.appMainTextStyles10whitebold,
      //           ),
      //                     );
      //       }
      //       ).toList();
      //     } else {
      //       return [];
      //     }
      // }



      // List<Widget> ownerInitials() {
      //   int maxLength = 3;
      //     List<dynamic> memberList = MyJsonFunction.toList(widget.currentCardModel.users??"[]");
          
      //     if (memberList.isNotEmpty) {
      //       List<String> initialsList = [];
            
      //       // Extract initials
      //       for (String member in memberList.cast<String>()) {
      //         List<String> names = member.split(" ");
      //         String initials = '';
              
      //         for (String name in names) {
      //           if (name.isNotEmpty) {
      //             initials += name[0].toUpperCase();
      //           }
      //         }
              
      //         if (initials.length != 2) {
      //           if (initials.length == 1) {
      //             initials += initials;
      //           } else if (initials.isNotEmpty) {
      //             String owner = initials[0] + initials[initials.length - 1];
      //             initials = owner;
      //           }
      //         }
              
      //         initialsList.add(initials);
      //       }
            
      //       // Limit the list length to a maximum of 5
      //       if (initialsList.length > maxLength) {
      //         initialsList = initialsList.sublist(0, maxLength);
      //       }
            
      //       List<Widget> widgets = [];
            
      //       // Generate widgets for initials
      //       for (int i = 0; i < initialsList.length; i++) {
      //         widgets.add(
      //           Container(
      //             margin: const EdgeInsets.only(right: 5),
      //             padding: const EdgeInsets.all(5),
      //             decoration: BoxDecoration(
      //               shape: BoxShape.circle,
      //               color: OwnerInitialColor.ownerInitialMap[initialsList[i]] ?? Colors.red,
      //             ),
      //             child: Text(
      //               initialsList[i],
      //               style: MyAppTextStyles.appMainTextStyles10whitebold,
      //             ),
      //           ),
      //         );
      //       }
            
      //       // Add a text widget if more than 4 members
      //       if (memberList.length > maxLength) {
      //         widgets.add(
      //           Container(
      //             margin: const EdgeInsets.only(right: 5),
      //             padding: const EdgeInsets.all(5),
      //             decoration: const BoxDecoration(
      //               shape: BoxShape.circle,
      //               color: Colors.blue, // Change color as needed
      //             ),
      //             child: Text(
      //               "+${memberList.length - maxLength}",
      //               style: MyAppTextStyles.appMainTextStyles10whitebold,
      //             ),
      //           ),
      //         );
      //       }
            
      //       return widgets;
      //     } else {
      //       return [];
      //     }
      //   }

      iconAssets(String imgPath,{Function()? onFun,String? tooltip,double? height,double? width}){
        return Tooltip(
          // padding: const EdgeInsets.all(Spacing.xlarge),
        decoration:  const BoxDecoration(
          color: AppColors.appMainColor,borderRadius:  BorderRadius.all(Radius.circular(5))),
        showDuration: const Duration(seconds: 3),
        
        preferBelow: true,
          message: tooltip ?? "",
          child: InkWell(
            onTap: onFun ?? (){},
            child: SizedBox(
              height: height ?? 20,
              width: width ??  20,
              // color: AppColors.appMainColor,
              child: Image.asset(imgPath,fit: BoxFit.fill,),
              // child: Center(child: Icon(icon,size: 20,color: AppColors.appMainColor,),),
            ),
          ),
        );
      }



      Widget markAsDone(BuildContext context){
        return Container(
        
          height: 20,
          width:50,
          decoration:  BoxDecoration(
            color: AppColors.appMainColor.withOpacity(0.99),
            borderRadius: const BorderRadius.all(Radius.circular(8))),
          child: Center(
            child: TextButton(
              child: const Text("Done",style: TextStyle(color: Colors.white,fontSize: 10),),
                onPressed: (){
                                showDialog(
                                  barrierDismissible: false,
                              context: context, builder: (context)=>CommentPopup(currCard : AppGlobals.globalList[widget.index],controller : homeScreenProvider.textEditingController, index: widget.index,isCompleted: true,));
                              },
                    // onPressed: (){
                    //   log("Mark as done");
                    //   // homeScreenProvider.
                    //   // homeScreenProvider.markAsDonePopup(this.context,widget.currentCardModel,widget.index);
                    // },
          ),
        ));
      }


        // Row isProgressRow(){
        //   return  Row(
        //     mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        //     children: [
        //       Text(MyAppString.done,style: MyAppTextStyles.appMainTextStyles14,),
        //       markAsDone()
        //     ],
        //   );
        // }

     
      // Widget dateContainer(){
      //   return GestureDetector(
      //     onTap: () async {
      //      homeScreenProvider.selectDateFromUI(this.context, widget.currentCardModel);

      //       },
      //     child: Container(
      //       height: 30,
      //       width:90,
      //       decoration: BoxDecoration(
      //         color: Colors.white,
      //         borderRadius: const BorderRadius.all(Radius.circular(5)),
      //         border: Border.all(width: 1,color: AppColors.appMainColor),
      //         boxShadow: [
      //       BoxShadow(
      //         color: AppColors.appMainColor.withOpacity(0.5),
      //         spreadRadius: 1,
      //         blurRadius:2,
      //         offset: const Offset(0, 2),
      //         ),
      //         ]
      //       ),
      //       child:  Center(child: Text(widget.currentCardModel.dueDate !=null ? widget.currentCardModel.dueDate .toString().substring(0,10) : "Set Due Date" ,style: MyAppTextStyles.appMainTextStyles12,)),
      //     ),
      //   );
      // }

      Future<void> urlLaunch(String url) async {
        
        if (!await launchUrl(Uri.parse(url),mode: LaunchMode.externalApplication)) {
          throw Exception('Could not launch $url');
        }
      }

      openNewWindow()async {
        final window = await DesktopMultiWindow.createWindow(jsonEncode(widget.currentCardModel.toJson()));
              window
                ..setFrame(const Offset(0, 0) & const Size(1280, 720))
                ..center()
                ..setTitle("Card Details")
                ..resizable(true)
                ..setFrameAutosaveName(widget.currentCardModel.title!)
                ..show();
      }

      Widget hoverCard(int id,String text, String url) {
        return ChangeNotifierProvider<HoveringProvider>.value(
          value: HoveringProvider(),
          child: Consumer<HoveringProvider>(
            builder: (context, hoveringProvider, _) {

              return MouseRegion(
                onEnter: (_) => hoveringProvider.setHovering(true),
                onExit: (_) => hoveringProvider.setHovering(false),
                child: InkWell(
                  onTap:() async {
                    await urlLaunch(url);
                  },
                  child: Text(
                  text,
                  maxLines: 10,
                  
                  style: GoogleFonts.roboto(
                    letterSpacing: 0.0,
                    wordSpacing: 0.0,
                    height: 1.1,
                    fontSize: 12,
                    color: hoveringProvider.isHovering ? AppColors.ligthBlue : AppColors.gray,
                    decoration: hoveringProvider.isHovering
                        ? TextDecoration.underline
                        : TextDecoration.none,
                    decorationColor: AppColors.ligthBlue
                    
                  ),
                  ),
                )
              );
            },
          ),
        );
      }

    


     dueDateUI(BuildContext context){
      return ChangeNotifierProvider(
        key: ValueKey(widget.currentCardModel.id),
        create: (context) => DueDateProvider(),
        child: InkWell(
          onTap: (){
            dueDateProvider.showCupertinoDateTime(context, widget.currentCardModel.dueDate ?? DateTime.now(), widget.currentCardModel);
            // homeScreenProvider.selectDateFromUI(context, widget.currentCardModel);
          },
          child: chip(widget.currentCardModel.dueDate == null ? "Set Due Date" : DateFormat('d MMM, h:mm a').format(widget.currentCardModel.dueDate!), 
            bgColor: widget.currentCardModel.dueDate != null ? widget.currentCardModel.dueDate!.isAfter(DateTime.now()) ? widget.currentCardModel.dueDate!.isAfter(DateTime.now().add(const Duration(days: 1))) ? Colors.green : Colors.amber : Colors.redAccent : null,
            style: widget.currentCardModel.dueDate != null ? MyAppTextStyles.appMainTextStyles10white : null
          )
          ),
      );
    }

     Widget topUI(){
      List<Widget> widgetList = [];
      List<String> labelsList = widget.currentCardModel.labels ?? [];
      labelsList.sort((a, b) => a.length.compareTo(b.length));

      widgetList.add(const SizedBox(width: 4));
      return SizedBox(
        width: 500,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: Row(
            spacing: 4,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              chip("${widget.currentCardModel.boardKey}${widget.currentCardModel.cardNumber}"),
              LabelDisplay(labels: widget.currentCardModel.labels ?? [])
            ]
          ),
        ),
      );
    }

    Widget centerUI(BuildContext context){
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Flexible(child: hoverCard(widget.currentCardModel.id!, "WBasdasdfasdfas asdf asd fas dfa sdf sad fas f asd  saf s fsa df sadf saf sa fsda f saf s fsd f df dsf sdaf sdaf sad f asf sadf sad fads fsad fsa dfdsa f dsaf saf dsaf sd fsda f adsf asf sad fsda fsad f sdaf sdaf sfd fsd fsd fsd fs df sdf dsf sdf sdfjsdafhlksda f;ds fo dfo sdof sdaofsaodif jlsaid fosdaf", "${MyAppUrlString.hostName}/${widget.currentCardModel.slug}")),
            Flexible(child: hoverCard(widget.currentCardModel.id!, widget.currentCardModel.title ?? "No title", "${MyAppUrlString.hostName}/${widget.currentCardModel.slug}")),
            
            widget.isCompleted == null
            ? SizedBox(
              width: 50,
              child: Column(
                children: [
                  (widget.currentCardModel.status == AppGlobals.status[1] && widget.index ==0) ? markAsDone(context) : const SizedBox(),
                  (widget.currentCardModel.status == AppGlobals.status[1] && widget.index ==0) ? const SizedBox(height: 10) : const SizedBox(),
                  
                  InkWell(
                    onTap: () {
                      homeScreenProvider.updateOnTapStartPause(widget.currentCardModel, widget.index, context);
                    },
                  child: iconStack()
                  ),
                ],
              ),
            )
            : myAppButton(text: "Add Comment",fun: widget.commentFunction,width: 100,height: 12, textStyle: MyAppTextStyles.appMainTextStyles10white, hPadding: 4, vPadding: 4, radius: 6)
        ]),
      );
    }

    Widget showWorkingTime(){
      int? val;
      if(widget.index == 0 && widget.currentCardModel.status == AppGlobals.status[1]){
        val = homeScreenProvider.currWorkingTime;
      }
      val ??= widget.currentCardModel.totalWorkingTime ?? 0;
      return chip("Activation Time: ${HelperFunction.formatWorkingHours(val)}", bgColor: AppColors.ligthBlue.withAlpha(30));
    }

    Widget bottomUI(BuildContext context){

      return SizedBox(
        width: 500,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            // spacing: 4,
            children: [
              chip(widget.currentCardModel.boardName!),
              Row(
                spacing: 6,
                children: [
                  
                IgnorePointer(
                  ignoring: widget.isCompleted == null ? false : true,
                  child: widget.isCompleted == null ? DueDateUI(card: widget.currentCardModel) : widget.currentCardModel.dueDate != null ? DueDateUI(card: widget.currentCardModel) : const SizedBox()),
                ActivationTimeUi(index: widget.index, card: widget.currentCardModel)
              ],)
              
          
            ]
            ),
        ),
      );
    }


    @override
     Widget build(BuildContext context){
       return Container(
        constraints: const BoxConstraints(minHeight: 90),
             decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: Colors.black87.withValues(alpha: 0.3),
            spreadRadius: 1,
            blurRadius: 1,
            offset: const Offset(0, 1),
          ),
        ],
        borderRadius: const BorderRadius.all(Radius.circular(5)),
        color: widget.c ??Colors.white,
             ),
             padding: const EdgeInsets.symmetric(vertical: 8),
            //  padding: const EdgeInsets.only(left: 5,right: 5,bottom: 6,top: 4),
             margin: const EdgeInsets.all(10),
             child: Column(
              spacing: 5,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
               children: [
                
                topUI(),

                centerUI(context),

                bottomUI(context)

                // Wrap(
                //   children: [
                //     SizedBox(
                        // color: Colors.red,
                        // height: 20,
                        // child: buildHoverText(text: "WB${widget.currentCardModel.cardNumber}: ${widget.currentCardModel.title ?? ""}", url: url)
                        // child: hoverCard(widget.currentCardModel.id!, "WB${widget.currentCardModel.cardNumber}: ${widget.currentCardModel.title ?? ""}",  url)
                        // child: hoverCard(widget.currentCardModel.id!, "WBasdasdfasdfas asdf asd fas dfa sdf sad fas f asd  saf s fsa df sadf saf sa fsda f saf s fsd f df dsf sdaf sdaf sad f asf sadf sad fads fsad fsa dfdsa f dsaf saf dsaf sd fsda f adsf asf sad fsda fsad f sdaf sdaf sfd fsd fsd fsd fs df sdf dsf sdf sdfjsdafhlksda f;ds fo dfo sdof sdaofsaodif jlsaid fosdaf",  url)
                        // child: Text(
                        //   "WB${widget.currentCardModel.cardNumber}: ${widget.currentCardModel.title ?? ""}",
                        //   style:MyAppTextStyles.simpleTextStyles,
                        //   overflow: TextOverflow.ellipsis,
                        //   maxLines: 1,
                        // ),
                      // ),
                      // SizedBox(
                      //   // color: Colors.green,
                      //   height: 28,
                      //   child: Text(
                      //     widget.currentCardModel.description ?? "",
                      //     style:MyAppTextStyles.appMainTextStyles10black,
                      //     overflow: TextOverflow.ellipsis,
                      //     maxLines: 2,
                      //   )
                      // ),
                                    
                      // Container(
                      //   height: 22,
                      //   // color: Colors.amber,
                      // )
                      // Column(
                      //   children: [
                      //     Row(
                      //       children: [
                      //         Container()
                      //         // if (ownerInitials().isNotEmpty) Row(children: ownerInitials()),
                      //         // if (labelsContainer().isNotEmpty) Row(children: labelsContainer()),
                      //       ],
                      //     ),
                      //   ],
                      // ),
          //   ],
          // ),
                //  ),
                    // Container(
                    //   width: 100,
                    //   margin: const EdgeInsets.only(left: 10),
                    //   child: Column(
                    //     mainAxisAlignment: MainAxisAlignment.spaceAround,
                    //     children: [
                    //       // if (widget.currentCardModel.status == AppGlobals.status[1] && widget.index ==0) markAsDone()
                    //       // else dateContainer(),
                    //       Row(
                    //         mainAxisAlignment: MainAxisAlignment.spaceAround,
                    //         crossAxisAlignment: CrossAxisAlignment.center,
                    //         children: [
                              // iconAssets(MyAppAssets.commentIcon,tooltip: "Add Comment",onFun: (){
                              //   showDialog(
                              //     barrierDismissible: false,
                              // context: context, builder: (context)=>CommentPopup(cardId : AppGlobals.globalList[widget.index].id!,controller : homeScreenProvider.textEditingController));
                              // }),
                    //           iconAssets(MyAppAssets.calendarIcon,
                    //           tooltip: widget.currentCardModel.dueDate == null ? "Set Due Date" : DateFormat('d MMM, h:mm a').format(widget.currentCardModel.dueDate!),
                    //           onFun: ()  {
                    //              homeScreenProvider.selectDateFromUI(context, widget.currentCardModel);
                    //           },height: 25,width: 25),
          
                    //           iconAssets(MyAppAssets.doneIcon,tooltip: "Done",onFun: (){
                    //             homeScreenProvider.markAsDonePopup(context,widget.currentCardModel,widget.index);
                    //           }),
                    //         ],
                    //       ),
                    //       GestureDetector(
                    //         onTap:  (){
          
                    //         homeScreenProvider.updateOnTapStartPause(widget.currentCardModel, widget.index);
                    //         },
                    //         child: Container(
                    //           height: 30,
                    //           width:90,
                    //           decoration: BoxDecoration(
                    //             color:(widget.currentCardModel.status == AppGlobals.status[1] && widget.index ==0) ? AppColors.successColor : AppColors.appMainColor,
                    //             borderRadius: const BorderRadius.all(Radius.circular(5)),
                    //             // border: Border.all(width: 1,color: AppColors.appMainColor),
                    //           //   boxShadow: [
                    //           // BoxShadow(
                    //           //   color: AppColors.appMainColor.withOpacity(0.5),
                    //           //   spreadRadius: 1,
                    //           //   blurRadius:2,
                    //           //   offset: const Offset(0, 2),
                    //           //   ),
                    //           //   ]
                    //           ),
                    //           // child: Center(child: Text(
                    //           //   (widget.currentCardModel.status == AppGlobals.status[1] && widget.index ==0) ? "Start" : "Pause",style: MyAppTextStyles.appColorTextStyles14,
                    //           // ))
                    //           child: Row(
                    //             mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    //             crossAxisAlignment: CrossAxisAlignment.center,
                    //             children: [
                    //               // if (widget.currentCardModel.listId == 1 && widget.index ==0) Text("Pause",style: MyAppTextStyles.appColorTextStyles14,)
                    //               // else Text("Play",style: MyAppTextStyles.appColorTextStyles14,),
                    //               if (widget.currentCardModel.status == AppGlobals.status[1] && widget.index ==0) Text("Pause",style: MyAppTextStyles.appColorTextStyles14,)
                    //               else Text("Start",style: MyAppTextStyles.appColorTextStyles14,),
                    //               // GestureDetector(
                    
                    //               //   onTap:(){
                    //               //     homeScreenProvider.updateOnTapStartPause(widget.currentCardModel, widget.index);
                    //               //   }
                    //               //   ,
                    //               //   child: 
                    //               iconStack(),
                    //               // ),
                    //             ],
                    //           ),
                    //         ),
                    //       ),
                    //     ],
                    //   ),
                    // )
                //   ],
                //  ),

                  
               ],
             ),
           );
     }



}
