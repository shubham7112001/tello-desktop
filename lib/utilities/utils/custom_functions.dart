import 'package:devlog/globals/global.dart';

class CustomFunctions {
  static Future sortByStatusAndListPriority() async {
    String inProgress = "In Progress";

    AppGlobals.globalList.sort((a, b) {
      if (a.status != b.status) {
        return a.status == AppGlobals.status[1] ? -1 : 1;
      }

      if (a.status == AppGlobals.status[1] && b.status != AppGlobals.status[1]) return -1;
      if (b.status == AppGlobals.status[1] && a.status != AppGlobals.status[1]) return 1;

      if (a.listName == inProgress && b.listName == inProgress) {
        return a.pos!.compareTo(b.pos!);
      }

      if (a.listName == inProgress) return -1;
      if (b.listName == inProgress) return 1;

      

      return a.pos!.compareTo(b.pos!);

    });
  }

   static  convertDateToString(DateTime? date){
  if(date == null) return null;
    String res = date.toString();
  res = "${res.substring(0,10)} ${res.substring(11,19)}";
    return res;
  }
}