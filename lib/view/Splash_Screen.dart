import 'package:eyes/utils/colors.dart';
import 'package:eyes/utils/const/images.dart';
import 'package:eyes/view/reusedWidgets/languageswitch.dart';
import 'package:eyes/view/reusedWidgets/startButton.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController controller;
  late AnimationController slidecontroller;
  late Animation<Offset> slidingAnimation;
  late Animation<Offset> slidingAnimation2;

  @override
  void initState() {
    super.initState();
    controller = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    );
    slidecontroller = AnimationController(
      duration: const Duration(seconds: 5),
      vsync: this,
    );
    slidingAnimation = Tween<Offset>(
      begin: Offset(0, 10),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: controller, curve: Curves.easeInOut));

    slidingAnimation2 = Tween<Offset>(
      begin: Offset(0, 10),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: controller, curve: Curves.easeInOut));

    controller.forward();
    controller.addListener(() {
      setState(() {});
    });

    slidecontroller.forward();
    slidecontroller.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    controller.dispose();
    slidecontroller.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.groundColor,
      body: SafeArea(
        child: Center(
          child: Container(
            //   height: MediaQuery.of(context).size.height * 0.6,
            width: MediaQuery.of(context).size.width,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(Images.logo2, height: 200, width: 200),
                SizedBox(height: 20),

                SlideTransition(
                  position: slidingAnimation,
                  child: Text(
                    'Tourism through local eyes',
                    style: TextStyle(
                      fontSize: 26,
                      fontFamily: 'mainfont',
                      color: AppColors.fontColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                SizedBox(height: 20),

                SlideTransition(
                  position: slidingAnimation2,
                  child: Text(
                    'سياحة بعيون اهلها ',
                    style: TextStyle(
                      color: AppColors.fontColor,
                      fontSize: 24,
                      fontFamily: 'mainfont',
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                SizedBox(height: 70),
                SlideTransition(
                  position: slidingAnimation2,
                  child: MainButton(
                    text: 'Get Started',
                    buttonwidth: MediaQuery.of(context).size.width * 0.5,
                    onpressed: () {},
                  ),
                ),
                SizedBox(height: 20),
                SlideTransition(
                  position: slidingAnimation2,
                  child: Languageswitch(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
