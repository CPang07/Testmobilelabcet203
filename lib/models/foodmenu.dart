// lib/models/foodmenu.dart 

// ✅ enum ชื่อเมนูอาหาร (ใช้ตรง ๆ แทนประเภท)
enum FoodType {
  sukiyPakRuam,    // สุกี้ผักรวม
  saladPak,        // สลัดผัก
  steakMoo,        // สเต็กหมู
  steakNeuaWagyu,  // สเต็กเนื้อวากิว
  burgerCheese,    // เบอร์เกอร์ชีส
  pizzaCheese,     // พิซซ่าชีส
  ramenJapan,      // ราเมนญี่ปุ่น
  tomYum,          // ต้มยำกุ้ง
  phadThai,        // ผัดไทยกุ้งสด
  gaengKiewWan,    // แกงเขียวหวานไก่
  khaoManGai,      // ข้าวมันไก่
  kuayTiewRuea,    // ก๋วยเตี๋ยวเรือ

  // ✅ ชนิดอาหารรวม ๆ
  tom,        // ต้ม
  tod,        // ทอด
  phad,       // ผัด
  pingYang,   // ปิ้ง/ย่าง/อบ
  neungTuun,  // นึ่ง/ตุ๋น
  janDuan,    // จานด่วน
  aHanWang,   // อาหารว่าง
  kruangDeum, // เครื่องดื่ม
}

// ✅ ฟังก์ชันแปลงเป็นชื่อภาษาไทย
String getThaiLabel(FoodType type) {
  switch (type) {
    case FoodType.sukiyPakRuam:
      return "สุกี้ผักรวม";
    case FoodType.saladPak:
      return "สลัดผัก";
    case FoodType.steakMoo:
      return "สเต็กหมู";
    case FoodType.steakNeuaWagyu:
      return "สเต็กเนื้อวากิว";
    case FoodType.burgerCheese:
      return "เบอร์เกอร์ชีส";
    case FoodType.pizzaCheese:
      return "พิซซ่าชีส";
    case FoodType.ramenJapan:
      return "ราเมนญี่ปุ่น";
    case FoodType.tomYum:
      return "ต้มยำกุ้ง";
    case FoodType.phadThai:
      return "ผัดไทยกุ้งสด";
    case FoodType.gaengKiewWan:
      return "แกงเขียวหวานไก่";
    case FoodType.khaoManGai:
      return "ข้าวมันไก่";
    case FoodType.kuayTiewRuea:
      return "ก๋วยเตี๋ยวเรือ";

    // ชนิดอาหารรวม
    case FoodType.tom:
      return "ต้ม";
    case FoodType.tod:
      return "ทอด";
    case FoodType.phad:
      return "ผัด";
    case FoodType.pingYang:
      return "ปิ้ง/ย่าง/อบ";
    case FoodType.neungTuun:
      return "นึ่ง/ตุ๋น";
    case FoodType.janDuan:
      return "จานด่วน";
    case FoodType.aHanWang:
      return "อาหารว่าง";
    case FoodType.kruangDeum:
      return "เครื่องดื่ม";
  }
}

// ✅ Enum รูปภาพอาหาร
enum Foodpic {
  menu1(namefood: "สุกี้", image: "assets/images/1.png"),
  menu2(namefood: "สลัดรวม", image: "assets/images/2.png"),
  menu3(namefood: "สเต็กหมู", image: "assets/images/3.png"),
  menu4(namefood: "สเต็กเนื้อ", image: "assets/images/4.png"),
  menu5(namefood: "แฮมเบอร์เกอร์", image: "assets/images/5.png"),
  menu6(namefood: "พิซซ่า", image: "assets/images/6.png"),
  menu7(namefood: "ราเมนญี่ปุ่น", image: "assets/images/7.png"),
  menu8(namefood: "ต้มยำกุ้ง", image: "assets/images/8.png"),
  menu9(namefood: "ผัดไทยกุ้งสด", image: "assets/images/9.png"),
  menu10(namefood: "แกงเขียวหวานไก่", image: "assets/images/10.png"),
  menu11(namefood: "ข้าวมันไก่", image: "assets/images/11.png"),
  menu12(namefood: "ก๋วยเตี๋ยวเรือ", image: "assets/images/12.png");

  const Foodpic({required this.namefood, required this.image});
  final String namefood;
  final String image;
}

// ✅ คลาสเมนูอาหาร
class FoodMenu {
  final String name;
  final FoodType type;
  final String component;
  final int price;
  final Foodpic foodpic;

  FoodMenu({
    required this.name,
    required this.type,
    required this.component,
    required this.price,
    required this.foodpic,
  });
}

// ✅ ตัวอย่างข้อมูลเมนู
List<FoodMenu> emp = [
  FoodMenu(
    name: getThaiLabel(FoodType.sukiyPakRuam),
    type: FoodType.sukiyPakRuam,
    component: "ไข่, ผัก, หมู, วุ้นเส้น",
    price: 129,
    foodpic: Foodpic.menu1,
  ),
  FoodMenu(
    name: getThaiLabel(FoodType.saladPak),
    type: FoodType.saladPak,
    component: "ผักรวม, น้ำสลัด, มะเขือเทศ",
    price: 89,
    foodpic: Foodpic.menu2,
  ),
  FoodMenu(
    name: getThaiLabel(FoodType.steakMoo),
    type: FoodType.steakMoo,
    component: "หมู, ผักต้ม, มะเขือเทศ",
    price: 159,
    foodpic: Foodpic.menu3,
  ),
  FoodMenu(
    name: getThaiLabel(FoodType.steakNeuaWagyu),
    type: FoodType.steakNeuaWagyu,
    component: "เนื้อ, ไข่, มะเขือเทศ, ผัก",
    price: 179,
    foodpic: Foodpic.menu4,
  ),
  FoodMenu(
    name: getThaiLabel(FoodType.burgerCheese),
    type: FoodType.burgerCheese,
    component: "ขนมปัง, เนื้อ, ชีส, ผัก",
    price: 99,
    foodpic: Foodpic.menu5,
  ),
  FoodMenu(
    name: getThaiLabel(FoodType.pizzaCheese),
    type: FoodType.pizzaCheese,
    component: "แป้ง, ชีส, ไส้กรอก, ซอส",
    price: 149,
    foodpic: Foodpic.menu6,
  ),
  FoodMenu(
    name: getThaiLabel(FoodType.ramenJapan),
    type: FoodType.ramenJapan,
    component: "เส้นราเมน, ไข่, หมูชาชู",
    price: 129,
    foodpic: Foodpic.menu7,
  ),
  FoodMenu(
    name: getThaiLabel(FoodType.tomYum),
    type: FoodType.tomYum,
    component: "กุ้ง, ข่า, ตะไคร้, ใบมะกรูด, เห็ด, พริก",
    price: 150,
    foodpic: Foodpic.menu8,
  ),
  FoodMenu(
    name: getThaiLabel(FoodType.phadThai),
    type: FoodType.phadThai,
    component: "เส้นจันทร์, กุ้ง, เต้าหู้, ไข่, ถั่วงอก",
    price: 120,
    foodpic: Foodpic.menu9,
  ),
  FoodMenu(
    name: getThaiLabel(FoodType.gaengKiewWan),
    type: FoodType.gaengKiewWan,
    component: "เนื้อไก่, มะเขือ, พริกแกงเขียวหวาน, กะทิ, โหระพา",
    price: 140,
    foodpic: Foodpic.menu10,
  ),
  FoodMenu(
    name: getThaiLabel(FoodType.khaoManGai),
    type: FoodType.khaoManGai,
    component: "ข้าวหอมมัน, เนื้อไก่ต้ม, น้ำจิ้มเต้าเจี้ยว, น้ำซุป",
    price: 80,
    foodpic: Foodpic.menu11,
  ),
  FoodMenu(
    name: getThaiLabel(FoodType.kuayTiewRuea),
    type: FoodType.kuayTiewRuea,
    component: "เส้นเล็ก/หมี่, เนื้อหมู/เนื้อวัว, ลูกชิ้น, น้ำซุปเข้มข้น",
    price: 60,
    foodpic: Foodpic.menu12,
  ),
];
