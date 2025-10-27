// Automatic FlutterFlow imports
import '/backend/schema/structs/index.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:add_2_calendar/add_2_calendar.dart';
import 'dart:async';

Future<void> addEventToDeviceCalendar(
  String? title, // เปลี่ยนเป็น String? เพื่อรับค่า Nullable
  String? description, // เปลี่ยนเป็น String? เพื่อรับค่า Nullable
  DateTime? startTime, // เปลี่ยนเป็น DateTime?
  DateTime? endTime, // เปลี่ยนเป็น DateTime?
) async {
  // กำหนดค่าเริ่มต้นเป็น DateTime.now() หาก Arguments เป็นค่าว่าง
  final DateTime now = DateTime.now();
  final DateTime finalStartTime = startTime ?? now;
  // กำหนดเวลาสิ้นสุดเป็น 1 ชั่วโมงหลังเวลาเริ่มต้น หากเป็นค่าว่าง
  final DateTime finalEndTime =
      endTime ?? finalStartTime.add(const Duration(hours: 1));

  // กำหนดชื่อกิจกรรมเริ่มต้น หากไม่มีการส่งชื่อมา
  final String finalTitle = title ?? 'กิจกรรมจากแอปพลิเคชัน';
  final String finalDescription = title ??
      'รายละเอียดกิจกรรม (สามารถเพิ่ม Argument สำหรับ Description ได้)';

  // สร้างอ็อบเจกต์ Event
  final Event event = Event(
    title: finalTitle,
    description: finalDescription,
    location: 'สถานที่จัดงาน (ถ้ามี)',
    startDate: finalStartTime,
    endDate: finalEndTime,
    allDay: false,
  );

  // เปิดหน้าต่างเพิ่ม Event
  Add2Calendar.addEvent2Cal(event);
}
// DO NOT REMOVE OR MODIFY THE CODE BELOW!
