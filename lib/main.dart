import 'package:flutter/material.dart';
import 'package:to_do_afternoon/view/log_in_screen.dart';
import 'package:to_do_afternoon/view/profile_screen.dart';
import 'package:to_do_afternoon/view/splash_screen.dart';
import 'package:to_do_afternoon/view/to_do_screen.dart';

void main(){
  runApp(Main());
}
class Main extends StatelessWidget {
  const Main({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: SplashScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
