import 'package:api_tetorial/Second_Home_Screen.dart';
import 'package:flutter/material.dart';

import 'Third_Home_Screen.dart';
import 'home_screen.dart';

void main(){
  runApp(
    MyApp()
  );
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Api",
      home: ThirdHomeScreen(),
    );
  }
}

