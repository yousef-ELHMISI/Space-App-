import 'package:flutter/cupertino.dart';

import 'app_color.dart';

class DataOfPlanet extends StatelessWidget {
  String label ;
  String value;

  DataOfPlanet({super.key, required this.label, required this.value});


  @override
  Widget build(BuildContext context) {
    return Text(
        '$label : $value',
        style: TextStyle(
          color: AppColor.whiteColor,
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
      );
  }
}
