import 'package:flutter/material.dart';
import 'package:news_online_c16/modules/splash/pages/splash_screen.dart';


GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      navigatorKey: navigatorKey,
      title: 'Flutter Demo',
      home: SplashScreen(),
    );
  }
}

extension Nav on Widget {
  go() => Navigator.push(navigatorKey.currentContext!, MaterialPageRoute(builder: (context) {
    return this;
  },),) ;

  /// to Navigate and Replacement Screen
  navigateReplace() => Navigator.pushReplacement(navigatorKey.currentContext!, MaterialPageRoute(builder: (context) {
    return this;
  },),) ;
}
