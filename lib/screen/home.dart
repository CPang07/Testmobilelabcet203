import 'package:flutter/material.dart';
import '../models/activity.dart';
import 'addform.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 5, // ✅ จำนวนแท็บ
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            "RMUTR Activities",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          centerTitle: false, // เอา title ไปด้านซ้าย
          backgroundColor: const Color.fromARGB(255, 255, 135, 30),

          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(70),
            child: Container(
              color: const Color.fromARGB(255, 255, 136, 38),
              child: const TabBar(
                // ❌ ลบ isScrollable ออก เพื่อให้ทุก tab เท่ากัน
                labelColor: Colors.black,
                unselectedLabelColor: Colors.brown,
                labelStyle: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
                indicatorColor: Colors.red,
                indicatorWeight: 3,
                tabs: [
                  Tab(icon: Icon(Icons.grid_on), text: "ทั้งหมด"),
                  Tab(icon: Icon(Icons.school), text: "วิชาการ"),
                  Tab(icon: Icon(Icons.sports_soccer), text: "กีฬา"),
                  Tab(icon: Icon(Icons.volunteer_activism), text: "จิตอาสา"),
                  Tab(icon: Icon(Icons.people), text: "สังคม"),
                ],
              ),
            ),
          ),
        ),
        body: TabBarView(
          children: [
            _buildList(null),
            _buildList(ActivityType.academic),
            _buildList(ActivityType.sport),
            _buildList(ActivityType.volunteer),
            _buildList(ActivityType.social),
          ],
        ),
        floatingActionButton: FloatingActionButton(
          backgroundColor: const Color.fromARGB(255, 255, 24, 89),
          child: const Icon(Icons.add),
          onPressed: () async {
            final result = await Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const AddForm()),
            );
            if (result is Activity) {
              setState(() {
                sampleActivities.add(result);
              });
            }
          },
        ),
      ),
    );
  }

  // ✅ ฟังก์ชันสร้าง List ของกิจกรรม
  Widget _buildList(ActivityType? filter) {
    final filteredList = filter == null
        ? sampleActivities
        : sampleActivities.where((a) => a.type == filter).toList();

    return ListView.builder(
      itemCount: filteredList.length,
      itemBuilder: (context, index) {
        final act = filteredList[index];
        return Card(
          margin: const EdgeInsets.all(12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 4,
          child: InkWell(
            borderRadius: BorderRadius.circular(12),
            onTap: () {
              Navigator.pushNamed(
                context,
                '/item',
                arguments: act,
              );
            },
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(12),
                    topRight: Radius.circular(12),
                  ),
                  child: Image.network(
                    act.imageUrl,
                    width: double.infinity,
                    height: 180,
                    fit: BoxFit.cover,
                    errorBuilder: (ctx, error, stack) =>
                        const Icon(Icons.broken_image, size: 80),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        act.title,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          const Icon(Icons.category, size: 18, color: Colors.grey),
                          const SizedBox(width: 6),
                          Text("ประเภท: ${getThaiLabel(act.type)}"),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          const Icon(Icons.place, size: 18, color: Colors.grey),
                          const SizedBox(width: 6),
                          Text("สถานที่: ${act.location}"),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          const Icon(Icons.access_time, size: 18, color: Colors.grey),
                          const SizedBox(width: 6),
                          Text("วันเวลา: ${act.dateTime.toString().substring(0, 16)}"),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
