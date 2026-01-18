import 'package:eyes/utils/colors.dart';
import 'package:flutter/material.dart';

class Languageswitch extends StatelessWidget {
  Languageswitch({super.key});

  var items = ['Arabic', 'English', 'French'];
  String dropdownvalue = 'English';
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 150,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          color: const Color.fromARGB(137, 203, 147, 5),
        ),

        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.language, color: Colors.white, size: 30),
            SizedBox(width: 10),
            DropdownButton(
              value: dropdownvalue,
              items: items.map((String item) {
                return DropdownMenuItem(
                  value: item,
                  child: Text(
                    item,
                    style: TextStyle(color: AppColors.fontColor),
                  ),
                );
              }).toList(),
              onChanged: (String? newvalue) {
                dropdownvalue = newvalue!;
              },
            ),
          ],
        ),
      ),
    );
  }
}
