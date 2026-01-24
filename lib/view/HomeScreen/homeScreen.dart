import 'package:eyes/utils/colors.dart';
import 'package:eyes/utils/const/images.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      appBar: AppBar(
        actionsPadding: EdgeInsets.only(right: 15),
        elevation: 0,
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.search, size: 30)),

          IconButton(
            onPressed: () {},
            icon: Icon(Icons.notifications, size: 30),
          ),
        ],
        backgroundColor: Colors.white,
        leadingWidth: 80,
        leading: Row(
          children: [
            SizedBox(width: 11),
            Image.asset(Images.logo1, height: 60, width: 60),
          ],
        ),
      ),
      body: Center(child: Text('Home Screen')),
    );
  }
}
