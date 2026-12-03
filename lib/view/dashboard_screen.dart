import 'package:flutter/material.dart';
import 'package:to_do_afternoon/constants/app_colors.dart';
import 'package:to_do_afternoon/view/profile_screen.dart';
import 'package:to_do_afternoon/view/to_do_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  List<Widget> myScreenList = [ToDoScreen(), ProfileScreen()];
  int myCurrentScreen = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgColor,
      body:
        myScreenList[myCurrentScreen],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: myCurrentScreen,
        onTap: (index){
          myCurrentScreen = index;
          setState(() {});
        },
        backgroundColor: AppColors.bgColor,
        selectedItemColor: AppColors.primaryText,
        unselectedItemColor: AppColors.secondaryText,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
      ]),
    );
  }
}
