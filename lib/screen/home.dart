import 'package:flutter/material.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // รูปที่ 1 + ข้อความ
          Column(
            children: [
              Image.asset(
                "assets/images/1.png",
                width: 200,
                height: 200,
              ),
              const SizedBox(height: 15),
              const Text(
                "ไข่กะทะ",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ],
          ),

          const SizedBox(height: 15), // ระยะห่างระหว่างภาพ

          // รูปที่ 2 + ข้อความ
          Column(
            children: [
              Image.asset(
                "assets/images/6.png",
                width: 200,
                height: 200,
              ),
              const SizedBox(height: 8),
              const Text(
                "พิซซ่า",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ],
          ),

          const SizedBox(height: 15), // ระยะห่างระหว่างภาพ

          // รูปที่ 3 + ข้อความ
          Column(
            children: [
              Image.asset(
                "assets/images/7.png",
                width: 200,
                height: 200,
              ),
              const SizedBox(height: 15),
              const Text(
                "ก๋วยเตี๋ยว",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
