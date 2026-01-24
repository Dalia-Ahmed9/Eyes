import 'package:flutter/widgets.dart';

class TextWidget extends StatelessWidget {
  const TextWidget({super.key, required this.text, required this.fontSize});
  final String text;
  final double fontSize;
  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(fontFamily: 'mainfont', fontSize: fontSize),
    );
  }
}
