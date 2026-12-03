import 'package:flutter/material.dart';
import 'package:to_do_afternoon/constants/app_colors.dart';
import 'package:to_do_afternoon/view/log_in_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    onInitCalled();
    super.initState();
  }

  Future<void> onInitCalled() async {
    await Future.delayed(Duration(seconds: 3));
    if (!mounted) return;
    var route = MaterialPageRoute(
        builder: (context){
          return LogInScreen();
        }
    );
    Navigator.pushReplacement(context, route);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgColor,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.task_alt, color: AppColors.fabColor, size: 50,),
            Text("DSTP-ToDo", style: TextStyle(color: AppColors.primaryText, fontSize: 28),),
            SizedBox(height: 5,),
            CircularProgressIndicator(
              color: AppColors.appbarColor,
              strokeWidth: 5,
            ),
          ],
        ),
      ),
    );
  }
}
