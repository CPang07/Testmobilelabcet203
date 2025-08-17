import 'package:flutter/material.dart';
import '../models/foodmenu.dart';

class AddForm extends StatefulWidget {
  const AddForm({super.key});

  @override
  State<AddForm> createState() => _AddFormState();
}

class _AddFormState extends State<AddForm> {
  final _formKey = GlobalKey<FormState>();

  // State เก็บค่าที่กรอก
  String _name = '';
  String _component = '';
  int _price = 0;
  FoodType? _foodType;              // ต้องเลือก
  Foodpic _foodpic = Foodpic.menu1; // ค่าเริ่มต้นของรูป

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,   // ✅ เพิ่มตรงนี้
      appBar: AppBar(
        title: const Text("เพิ่มข้อมูล"),
        backgroundColor: const Color.fromARGB(255, 170, 245, 255),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(30),
          child: Form(
            key: _formKey,
            // ✅ ครอบด้วย SingleChildScrollView
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                children: [
                  // ✅ ชื่ออาหาร
                  TextFormField(
                    maxLength: 20,
                    decoration: const InputDecoration(
                      label: Text("ชื่ออาหาร", style: TextStyle(fontSize: 20)),
                    ),
                    validator: (v) =>
                        (v == null || v.trim().isEmpty) ? "กรุณากรอกชื่ออาหาร" : null,
                    onSaved: (v) => _name = v!.trim(),
                  ),

                  // ✅ ส่วนประกอบสำคัญ
                  TextFormField(
                    maxLength: 100,
                    decoration: const InputDecoration(
                      label: Text("ส่วนประกอบสำคัญ", style: TextStyle(fontSize: 20)),
                    ),
                    validator: (v) =>
                        (v == null || v.trim().isEmpty) ? "กรุณากรอกส่วนประกอบสำคัญ" : null,
                    onSaved: (v) => _component = v!.trim(),
                  ),

                  // ✅ ราคา
                  TextFormField(
                    keyboardType: TextInputType.number, // ✅ จะเด้งคีย์บอร์ดตัวเลข
                    decoration: const InputDecoration(
                      label: Text("ราคา", style: TextStyle(fontSize: 20)),
                    ),
                    validator: (v) {
                      if (v == null || v.isEmpty) return "กรุณากรอกราคา";
                      if (int.tryParse(v) == null) return "กรุณากรอกเป็นตัวเลข";
                      return null;
                    },
                    onSaved: (v) => _price = int.parse(v!),
                  ),

                  const SizedBox(height: 12),

                  // ✅ Dropdown: ชนิดอาหาร
                  DropdownButtonFormField<FoodType>(
                    decoration: const InputDecoration(
                      label: Text("ชนิดอาหาร", style: TextStyle(fontSize: 20)),
                    ),
                    value: _foodType,
                    items: FoodType.values
                        .map((type) => DropdownMenuItem(
                              value: type,
                              child: Text(getThaiLabel(type)),
                            ))
                        .toList(),
                    onChanged: (value) => setState(() => _foodType = value),
                    validator: (value) => value == null ? "กรุณาเลือกชนิดอาหาร" : null,
                  ),

                  const SizedBox(height: 12),

                  // ✅ Dropdown: รูปภาพ + ชื่ออาหาร
                  DropdownButtonFormField<Foodpic>(
                    decoration: const InputDecoration(
                      label: Text("เลือกรูปภาพ", style: TextStyle(fontSize: 20)),
                    ),
                    value: _foodpic,
                    items: Foodpic.values.map((pic) {
                      return DropdownMenuItem(
                        value: pic,
                        child: Row(
                          children: [
                            Text(pic.namefood),                // แสดงชื่อ
                            const SizedBox(width: 10),        // เว้นระยะ
                            Image.asset(
                              pic.image,                      // แสดงรูป
                              width: 30,
                              height: 30,
                              fit: BoxFit.cover,
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                    onChanged: (value) {
                      if (value != null) setState(() => _foodpic = value);
                    },
                  ),

                  const SizedBox(height: 20),

                  // ✅ ปุ่มบันทึก
                  FilledButton(
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        _formKey.currentState!.save();

                        final newItem = FoodMenu(
                          name: _name,
                          component: _component,
                          price: _price,
                          type: _foodType!,
                          foodpic: _foodpic,
                        );

                        emp.add(newItem);

                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('บันทึกแล้ว: ${newItem.name}')),
                        );

                        Navigator.pop(context, newItem);
                      }
                    },
                    style: FilledButton.styleFrom(backgroundColor: Colors.blue),
                    child: const Text("บันทึก", style: TextStyle(fontSize: 20)),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
