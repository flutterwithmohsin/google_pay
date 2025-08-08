import 'package:flutter/material.dart';
import 'package:google_pay/home_screen.dart';
import 'package:get/get.dart';
void main(){
  runApp( MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      home:HomeScreen(),
    );
  }
}