import 'package:flutter/material.dart';
import 'package:mobilelab1cet203/screen/item.dart';
import 'package:mobilelab1cet203/screen/addform.dart';

void main() {
  runApp(const MyApp());                     // ✅ เดิมเป็น AddForm()
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => const Item(),      // ✅ หน้าแรก
        '/addform': (context) => const AddForm(),  // ✅ เส้นทางไปหน้าเพิ่มข้อมูล
      },
    );
  }
}
