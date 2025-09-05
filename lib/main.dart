import 'package:flutter/material.dart';
import 'package:mobilelab1cet203/screen/home.dart';
import 'package:mobilelab1cet203/screen/item.dart';
import 'package:mobilelab1cet203/screen/addform.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "RMUTR Activities", // ตั้งชื่อแอป
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: const Color.fromARGB(255, 255, 123, 35),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color.fromARGB(255, 255, 129, 129),
          centerTitle: true,
          titleTextStyle: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Color.fromARGB(255, 255, 255, 255),
          ),
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const HomeScreen(),   // หน้าแรก
        '/item': (context) => const Item(),     // รายละเอียดกิจกรรม
        '/addform': (context) => const AddForm(), // เพิ่มกิจกรรม
      },
    );
  }
}
