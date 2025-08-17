import 'package:flutter/material.dart';
import '../models/foodmenu.dart';

class Item extends StatefulWidget {
  const Item({super.key});

  @override
  State<Item> createState() => _ItemState();
}

class _ItemState extends State<Item> {
  // ฟังก์ชันกำหนดสีพื้นหลัง ตามประเภท
  Color getBackgroundColor(FoodType type) {
    switch (type) {
      case FoodType.sukiyPakRuam:   // สุกี้
      case FoodType.ramenJapan:     // ราเมน
      case FoodType.tom:            // ต้ม
        return const Color(0xFFB3E5FC); // ฟ้าอ่อน

      case FoodType.saladPak:       // สลัด
      case FoodType.aHanWang:       // อาหารว่าง
        return const Color(0xFFC8E6C9); // เขียวอ่อน

      case FoodType.steakMoo:       // สเต็กหมู
      case FoodType.steakNeuaWagyu: // สเต็กเนื้อ
      case FoodType.pizzaCheese:    // พิซซ่า
      case FoodType.burgerCheese:   // เบอร์เกอร์
      case FoodType.tod:            // ทอด
        return const Color(0xFFFFF9C4); // เหลืองอ่อน

      case FoodType.phad:           // ผัด
      case FoodType.phadThai:       // ผัดไทย
        return const Color(0xFFFFE0B2); // ส้มอ่อน

      case FoodType.pingYang:       // ปิ้งย่าง/อบ
        return const Color(0xFFFFCC80); // ส้มพาสเทล

      case FoodType.neungTuun:      // นึ่ง/ตุ๋น
        return const Color(0xFFB2DFDB); // เขียวน้ำทะเล

      case FoodType.janDuan:        // จานด่วน
      case FoodType.khaoManGai:     // ข้าวมันไก่
      case FoodType.kuayTiewRuea:   // ก๋วยเตี๋ยว
        return const Color(0xFFE0E0E0); // เทาอ่อน

      case FoodType.gaengKiewWan:   // แกงเขียวหวาน
        return const Color(0xFFD1C4E9); // ม่วงอ่อน

      case FoodType.kruangDeum:     // เครื่องดื่ม
        return const Color(0xFFE1BEE7); // ม่วงพาสเทล

      default:
        return const Color(0xFFF5F5F5); // เทาอ่อน default
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("รายการเมนูอาหาร"),
        backgroundColor: const Color.fromARGB(255, 141, 255, 247),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: emp.length,
              itemBuilder: (context, index) {
                final food = emp[index];
                return Container(
                  margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: getBackgroundColor(food.type),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: const [
                      BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(2, 2)),
                    ],
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              food.name,
                              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              "ประเภทอาหาร : ${getThaiLabel(food.type)}",
                              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                            ),
                            Text(
                              "ส่วนประกอบ : ${food.component}",
                              style: const TextStyle(fontSize: 14),
                            ),
                            Text(
                              "ราคา : ${food.price} บาท",
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.green,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.asset(
                          food.foodpic.image,
                          width: 100,
                          height: 100,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),

          // ปุ่ม Add → Routing ไปหน้า AddForm
          SizedBox(
            width: 100,
            height: 80,
            child: IconButton(
              icon: const Icon(Icons.add, size: 40, color: Colors.amber),
              onPressed: () async {
                final result = await Navigator.pushNamed(context, '/addform');
                if (result is FoodMenu) {
                  emp.add(result);
                  setState(() {});
                } else if (result == true) {
                  setState(() {});
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
