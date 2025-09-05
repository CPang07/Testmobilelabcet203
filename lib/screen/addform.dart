import 'package:flutter/material.dart';
import '../models/activity.dart';

class AddForm extends StatefulWidget {
  const AddForm({super.key});

  @override
  State<AddForm> createState() => _AddFormState();
}

class _AddFormState extends State<AddForm> {
  final _formKey = GlobalKey<FormState>();

  String _title = '';
  String _description = '';
  String _imageUrl = '';
  String _location = '';
  ActivityType? _type;
  DateTime _dateTime = DateTime.now();

  Future<void> _pickDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: _dateTime,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );
    if (date != null) {
      setState(() {
        _dateTime = DateTime(
          date.year,
          date.month,
          date.day,
          _dateTime.hour,
          _dateTime.minute,
        );
      });
    }
  }

  Future<void> _pickTime() async {
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(_dateTime),
    );
    if (time != null) {
      setState(() {
        _dateTime = DateTime(
          _dateTime.year,
          _dateTime.month,
          _dateTime.day,
          time.hour,
          time.minute,
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        title: const Text("เพิ่มกิจกรรมใหม่"),
        backgroundColor: const Color.fromARGB(255, 255, 138, 42),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                children: [
                  TextFormField(
                    decoration: const InputDecoration(
                      labelText: "ชื่องาน",
                      prefixIcon: Icon(Icons.title),
                    ),
                    validator: (v) =>
                        (v == null || v.trim().isEmpty) ? "กรุณากรอกชื่องาน" : null,
                    onSaved: (v) => _title = v!.trim(),
                  ),
                  const SizedBox(height: 12),

                  TextFormField(
                    decoration: const InputDecoration(
                      labelText: "รายละเอียดกิจกรรม",
                      prefixIcon: Icon(Icons.description),
                    ),
                    maxLines: 3,
                    validator: (v) =>
                        (v == null || v.trim().isEmpty) ? "กรุณากรอกรายละเอียด" : null,
                    onSaved: (v) => _description = v!.trim(),
                  ),
                  const SizedBox(height: 12),

                  TextFormField(
                    decoration: const InputDecoration(
                      labelText: "URL รูปภาพ",
                      prefixIcon: Icon(Icons.image),
                    ),
                    validator: (v) =>
                        (v == null || v.trim().isEmpty) ? "กรุณากรอก URL รูปภาพ" : null,
                    onSaved: (v) => _imageUrl = v!.trim(),
                  ),
                  const SizedBox(height: 12),

                  TextFormField(
                    decoration: const InputDecoration(
                      labelText: "สถานที่",
                      prefixIcon: Icon(Icons.place),
                    ),
                    validator: (v) =>
                        (v == null || v.trim().isEmpty) ? "กรุณากรอกสถานที่" : null,
                    onSaved: (v) => _location = v!.trim(),
                  ),
                  const SizedBox(height: 12),

                  DropdownButtonFormField<ActivityType>(
                    decoration: const InputDecoration(
                      labelText: "ประเภทกิจกรรม",
                      prefixIcon: Icon(Icons.category),
                    ),
                    value: _type,
                    items: ActivityType.values
                        .map((type) => DropdownMenuItem(
                              value: type,
                              child: Text(getThaiLabel(type)),
                            ))
                        .toList(),
                    onChanged: (value) => setState(() => _type = value),
                    validator: (value) =>
                        value == null ? "กรุณาเลือกประเภทกิจกรรม" : null,
                  ),
                  const SizedBox(height: 12),

                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          "วันที่: ${_dateTime.year}-${_dateTime.month.toString().padLeft(2, '0')}-${_dateTime.day.toString().padLeft(2, '0')}",
                        ),
                      ),
                      TextButton.icon(
                        onPressed: _pickDate,
                        icon: const Icon(Icons.calendar_today, color: Colors.purple),
                        label: const Text("เลือกวัน"),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),

                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          "เวลา: ${_dateTime.hour.toString().padLeft(2, '0')}:${_dateTime.minute.toString().padLeft(2, '0')}",
                        ),
                      ),
                      TextButton.icon(
                        onPressed: _pickTime,
                        icon: const Icon(Icons.access_time, color: Colors.purple),
                        label: const Text("เลือกเวลา"),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  FilledButton.icon(
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        _formKey.currentState!.save();

                        final newActivity = Activity(
                          title: _title,
                          description: _description,
                          imageUrl: _imageUrl,
                          location: _location,
                          type: _type!,
                          dateTime: _dateTime,
                        );



                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('บันทึกแล้ว: ${newActivity.title}')),
                        );

                        Navigator.pop(context, newActivity); // ส่งกลับไป HomeScreen
                      }
                    },
                    style: FilledButton.styleFrom(
                      backgroundColor: Colors.purple,
                    ),
                    icon: const Icon(Icons.save),
                    label: const Text("บันทึก", style: TextStyle(fontSize: 18)),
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
