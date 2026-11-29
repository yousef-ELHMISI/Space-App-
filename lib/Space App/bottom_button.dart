import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:space/Space%20App/details_planets.dart';
import 'app_color.dart';


class BottomButton extends StatelessWidget {
  String textButton;
  String routeTo;
  Object? arguments ;

  BottomButton({required this.routeTo, this.textButton = '', this.arguments});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Align(
        alignment: Alignment.bottomCenter,
        child: ElevatedButton(
          onPressed: () {
            Navigator.pushNamed(
                context,
                routeTo,
                arguments: arguments
            )

            ;
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColor.redColor,
            alignment: Alignment.centerLeft,
            padding: EdgeInsets.all(16),
          ),
          child: Row(
            children: [
              Text(
                'Explore $textButton',
                style: TextStyle(
                  color: AppColor.whiteColor,
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Spacer(),
              Icon(Icons.arrow_forward, color: AppColor.whiteColor),
            ],
          ),
        ),
      ),
    );
  }
}
