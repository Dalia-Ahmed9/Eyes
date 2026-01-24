import 'package:eyes/utils/colors.dart';
import 'package:flutter/material.dart';

class MainButton extends StatelessWidget {
  const MainButton({
    super.key,
    required this.text,
    required this.buttonwidth,
    required this.onpressed,
  });
  final String text;
  final double buttonwidth;
  final VoidCallback onpressed;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: buttonwidth,

      child: ElevatedButton(
        onPressed: onpressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.buttonColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Center(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 24,
                // fontWeight: FontWeight.bold,
                color: AppColors.whiteColor,
                fontFamily: 'mainfont',
              ),
            ),
          ),
        ),
      ),
    );
  }
}
