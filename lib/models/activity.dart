// lib/models/activity.dart

// ✅ Enum ประเภทกิจกรรม
enum ActivityType {
  academic,   // วิชาการ
  sport,      // กีฬา
  volunteer,  // จิตอาสา
  social,     // สังคม
}

// ✅ ฟังก์ชันแปลงเป็นชื่อภาษาไทย
String getThaiLabel(ActivityType type) {
  switch (type) {
    case ActivityType.academic:
      return "วิชาการ";
    case ActivityType.sport:
      return "กีฬา";
    case ActivityType.volunteer:
      return "จิตอาสา";
    case ActivityType.social:
      return "สังคม";
  }
}

// ✅ คลาสกิจกรรม
class Activity {
  final String title;       // ชื่องาน
  final String description; // รายละเอียด
  final String imageUrl;    // URL รูปภาพ
  final String location;    // สถานที่
  final ActivityType type;  // ประเภทกิจกรรม
  final DateTime dateTime;  // วันเวลา

  Activity({
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.location,
    required this.type,
    required this.dateTime,
  });
}


List<Activity> sampleActivities = [
  Activity(
    title: "สัมมนา AI เพื่อการศึกษา",
    description: "เรียนรู้การประยุกต์ใช้ AI ในการพัฒนาการเรียนการสอน",
    imageUrl: "https://www.tpsrental.com/wp-content/uploads/2024/03/asia-people-listen-in-business-seminar-presentation.jpg", 
    location: "หอประชุมใหญ่ RMUTR",
    type: ActivityType.academic,
    dateTime: DateTime(2025, 7, 20, 9, 0),
  ),
  Activity(
    title: "แข่งขันฟุตบอลเชื่อมความสัมพันธ์",
    description: "กิจกรรมกีฬาสร้างความสามัคคีในหมู่คณะ",
    imageUrl: "https://www.kuntana.com/wp-content/uploads/2015/09/%E0%B9%80%E0%B8%A1%E0%B8%AA%E0%B8%8B%E0%B8%B5%E0%B9%88%E0%B9%80%E0%B8%88.jpg",
    location: "สนามฟุตบอล RMUTR",
    type: ActivityType.sport,
    dateTime: DateTime(2025, 8, 5, 16, 0),
  ),
  Activity(
    title: "จิตอาสาทำความสะอาดวัด",
    description: "ร่วมกันทำความสะอาดพื้นที่วัด และปลูกต้นไม้",
    imageUrl: "https://www.thaihealth.or.th/data/content/2019/03/47829/cms/newscms_thaihealth_c_bcfmnorstxy1.jpg",
    location: "วัดใกล้มหาวิทยาลัย",
    type: ActivityType.volunteer,
    dateTime: DateTime(2025, 9, 12, 8, 30),
  ),
  Activity(
    title: "เทศกาลดนตรีและอาหาร",
    description: "สนุกกับการแสดงดนตรีสด และลิ้มลองอาหารจากหลากหลายบูธ",
    imageUrl: "https://media.istockphoto.com/id/1806011581/th/%E0%B8%A3%E0%B8%B9%E0%B8%9B%E0%B8%96%E0%B9%88%E0%B8%B2%E0%B8%A2/%E0%B8%84%E0%B8%99%E0%B8%AB%E0%B8%99%E0%B8%B8%E0%B9%88%E0%B8%A1%E0%B8%AA%E0%B8%B2%E0%B8%A7%E0%B8%97%E0%B8%B5%E0%B9%88%E0%B8%A1%E0%B8%B5%E0%B8%84%E0%B8%A7%E0%B8%B2%E0%B8%A1%E0%B8%AA%E0%B8%B8%E0%B8%82%E0%B8%A1%E0%B8%B2%E0%B8%81%E0%B9%80%E0%B8%81%E0%B8%B4%E0%B8%99%E0%B9%84%E0%B8%9B%E0%B9%80%E0%B8%95%E0%B9%89%E0%B8%99%E0%B8%A3%E0%B9%8D%E0%B8%B2%E0%B8%81%E0%B8%A3%E0%B8%B0%E0%B9%82%E0%B8%94%E0%B8%94%E0%B9%81%E0%B8%A5%E0%B8%B0%E0%B8%A3%E0%B9%89%E0%B8%AD%E0%B8%87%E0%B9%80%E0%B8%9E%E0%B8%A5%E0%B8%87%E0%B8%A3%E0%B8%B0%E0%B8%AB%E0%B8%A7%E0%B9%88%E0%B8%B2%E0%B8%87%E0%B8%84%E0%B8%AD%E0%B8%99%E0%B9%80%E0%B8%AA%E0%B8%B4%E0%B8%A3%E0%B9%8C%E0%B8%95%E0%B8%82%E0%B8%AD%E0%B8%87%E0%B8%81%E0%B8%A5%E0%B8%B8%E0%B9%88%E0%B8%A1%E0%B9%82%E0%B8%9B%E0%B8%A3%E0%B8%94-%E0%B9%80%E0%B8%97.jpg?s=612x612&w=0&k=20&c=sEE2FO_PymuDItnRYCBE61FOqvQn_fPnxwthwiYqRxg=", // ✅ รูปที่คุณให้มา
    location: "สนามหญ้า RMUTR",
    type: ActivityType.social,
    dateTime: DateTime(2025, 11, 20, 18, 30),
  ),
];
