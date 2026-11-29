import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:space/Space%20App/app_color.dart';
import 'package:space/Space%20App/bottom_button.dart';
import 'package:space/Space%20App/home_screen.dart';

class LoginScreen extends StatelessWidget {
  static const String routeName = 'login_screen';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0XFF0E0E0E),
      body: SafeArea(
        child: Stack(
          children: [
            Image.asset('assets/images/app_logo.png'),

            Padding(
              padding: EdgeInsets.all(20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'Explore',
                    style: TextStyle(
                      fontSize: 40,
                      color: AppColor.whiteColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'The',
                    style: TextStyle(
                      fontSize: 40,
                      color: AppColor.whiteColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'Universe ',
                    style: TextStyle(
                      fontSize: 40,
                      color: AppColor.whiteColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            BottomButton(routeTo: HomeScreen.routeName,)
          ],
        ),
      ),
    );
  }
}
