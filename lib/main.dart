
import 'package:flutter/material.dart';
import 'package:space/Space%20App/details_planets.dart';
import 'package:space/Space%20App/home_screen.dart';
import 'package:space/Space%20App/login_screen.dart';

void main () {
  runApp(
      MaterialApp(
        debugShowCheckedModeBanner: false,
        initialRoute: LoginScreen.routeName,
        routes: {
          LoginScreen.routeName : (context) => LoginScreen(),
          HomeScreen.routeName : (context) => HomeScreen(),
          DetailsPlanets.routeName : (context) => DetailsPlanets(),
        },

      )
  );

}