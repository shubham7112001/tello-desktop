import 'dart:io';

// import 'package:bitsdojo_window/bitsdojo_window.dart';
import 'package:flutter/material.dart';
import 'package:devlog/globals/global.dart';
import 'package:launch_at_startup/launch_at_startup.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:system_tray/system_tray.dart';
import 'package:tray_manager/tray_manager.dart' as tm;
import 'package:window_manager/window_manager.dart';
import 'package:devlog/utilities/app_assets/app_asset.dart';
import 'package:devlog/utilities/app_strings/app_strings.dart';
// import 'package:bitsdojo_window/bitsdojo_window.dart';

class MainInitializer with WindowListener{

  static Future mainInitializer()async{
      await windowManager.ensureInitialized();
      if(Platform.isMacOS)await windowManager.setSkipTaskbar(true);
      await windowManager.setResizable(false);
      // await windowManager.setMovable(false);
      windowManager.setMovable(true);
      await initSystemTray();
      await initWindowManager();
      await launchStartup();
  }
  // static Future<void> updateDB() async {
  //   List<CardModel> list = await ApiHelper.getAllUserCards();
  //         AppGlobals.databaseHelper.deleteAllCardModels();
  //     AppGlobals.databaseHelper.batchInsert(list);
  //   log("Get All User Cards Complete");


  // }

  

  static launchStartup() async {
    PackageInfo packageInfo = await PackageInfo.fromPlatform();

  launchAtStartup.setup(
    appName: packageInfo.appName,
    appPath: Platform.resolvedExecutable,
    // Set packageName parameter to support MSIX.
    packageName: 'dev.leanflutter.examples.launchatstartupexample',
  );

  await launchAtStartup.enable();
  await launchAtStartup.disable();
  bool isEnabled = await launchAtStartup.isEnabled();
  }

  

  static Future<void> initSystemTray() async {
    tm.Menu menu = tm.Menu(
      
       items  :  [
          tm.MenuItem(label: MyAppString.show, onClick: (menuItem) => AppGlobals.appWindow.show()),
        tm.MenuItem(label: MyAppString.hide, onClick: (menuItem) =>  AppGlobals.appWindow.hide()),
        tm.MenuItem(label: MyAppString.exit, onClick: (menuItem) =>  AppGlobals.appWindow.close()),
        ]
      );


      

    



  if(Platform.isWindows) {
    await AppGlobals.systemTray.initSystemTray(
    
    title: MyAppString.appTitle,
    iconPath: MyAppAssets.windowIconPath,
  );
  AppGlobals.systemTray.registerSystemTrayEventHandler((eventName) async {
    debugPrint("eventName: $eventName");
    
    
    if (eventName == kSystemTrayEventClick)  {
      windowManager.show();
      //  AppGlobals.systemTray.setImage(MyAppAssets.windowIconPath);   
    } else if (eventName == kSystemTrayEventDoubleClick) {
        AppGlobals.systemTray.popUpContextMenu();
    }
    else if (eventName == kSystemTrayEventRightClick) {
      await tm.trayManager.setContextMenu(menu);
      // windowManager.hide();
      // windowManager.minimize();
      //  AppGlobals.systemTray.setImage(MyAppAssets.taskBarHideWindowIconPath);
         
    }
    // AppGlobals.windowHandler != AppGlobals.windowHandler;
    
  });
  }





  


  


  
}
 
  static Future<void> initWindowManager() async{
    // windowManager.setSkipTaskbar(true);

    // PlatformMenu platformMenu = PlatformMenu(label: label, menus: menus)

   
  //   doWhenWindowReady(() {
  //   const initialSize = Size(500, 500);
  //   appWindow.minSize = initialSize;
  //   appWindow.maxSize = initialSize;
  //   appWindow.size = initialSize;
  //   appWindow.alignment = Platform.isWindows?Alignment.bottomRight : Alignment.topRight;
  //   appWindow.show();
  // });
  if(Platform.isWindows){
    WindowOptions windowOptions = const WindowOptions(
    size: Size(500,500),
    backgroundColor: Colors.transparent,
    skipTaskbar: true,
    titleBarStyle: TitleBarStyle.hidden,
    minimumSize:  Size(500,500),
    maximumSize:  Size(500,500)
  );
  
  windowManager.waitUntilReadyToShow(windowOptions, () async {
    windowManager.show();
    windowManager.setAlignment(
      Platform.isWindows?Alignment.bottomRight : Alignment.topRight,
    );

  });
  }
  // else if(Platform.isMacOS){
  //   WindowOptions windowOptions = const WindowOptions(
  //   size: Size(500,500),
  //   backgroundColor: Colors.transparent,
  //   skipTaskbar: true,
  //   titleBarStyle: TitleBarStyle.hidden,
  //   minimumSize:  Size(500,500),
  //   maximumSize:  Size(500,500)
  // );
  
  // windowManager.waitUntilReadyToShow(windowOptions, () async {
  //   windowManager.hide();
  //   windowManager.setAlignment(
  //     Platform.isWindows?Alignment.bottomRight : Alignment.topRight,
  //   );

  // });
  // }
    

}
}