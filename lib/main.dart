

import 'package:devlog/providers/activation_time_provider.dart';
import 'package:devlog/providers/comment_provider.dart';
import 'package:devlog/providers/due_date_provider.dart';
import 'package:devlog/providers/hovering_provider.dart';
import 'package:devlog/providers/labels_provider.dart';
import 'package:devlog/providers/logout_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:devlog/providers/home_screen_provider.dart';
import 'package:devlog/providers/auth_screen_provider.dart';
import 'package:devlog/utilities/app_strings/app_strings.dart';
import 'package:devlog/screens/splash_screen/splash_screen.dart';
import 'package:devlog/initialization_main/main_initialization.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

void main(List<String> args) async {
  WidgetsFlutterBinding.ensureInitialized();
  await MainInitializer.mainInitializer();
  
  runApp(MyApp(args: args));
}

class MyApp extends StatelessWidget {
  final List<String> args;
  const MyApp({super.key, required this.args});

  // mainInitializer(bool initialize) async {
  //   windowManager.setSkipTaskbar(true);
  //   if (initialize) {
  //     await MainInitializer.mainInitializer();
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    // final isFirstWindow = args.isNotEmpty && args.first == "multi_window";
    // final argument =
    //     args.isEmpty ? const {} : jsonDecode(args[2]) as Map<String, dynamic>;

    // mainInitializer(isFirstWindow);
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => HomeScreenProvider()),
        ChangeNotifierProvider(create: (_) => AuthScreenProvider()),
        ChangeNotifierProvider(create: (_) => CommentProvider()),
        ChangeNotifierProvider(create: (_) => LogoutProvider()),
        ChangeNotifierProvider(create: (_) => HoveringProvider()),
        ChangeNotifierProvider(create: (_) => LabelDisplayProvider()),
        ChangeNotifierProvider(create: (_) => DueDateProvider()),
        ChangeNotifierProvider(create: (_) => ActivationTimeProvider())
      ],
      child: MaterialApp(
          debugShowCheckedModeBanner: false,
          key: navigatorKey,
          title: MyAppString.appTitle,
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
            useMaterial3: true,
          ),
          // home: const SplashScreen(),
          // home: isFirstWindow
          //     ? FloatingWindowScreen(
          //         windowID: int.parse(args[1]),
          //         args: argument,
          //         windowController:
          //             WindowController.fromWindowId(int.parse(args[1])),
          //       )
          //     : const SplashScreen(windowID: 0))
            home   : const SplashScreen(windowID: 0))
              
    );
  }
}


