import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:routesafe_driver_app/Screens/attendance.dart';
import 'package:routesafe_driver_app/Screens/emergency_alrt.dart';
import 'package:routesafe_driver_app/Screens/route_page.dart';

class Appnavigator {
  static void toAttendacePage(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const Attendance()),
    );
  }

  static void toRoutePage(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const RoutePage()),
    );
  }

  static void toEmergencyPage(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const EmergencyAlrt()),
    );
  }
}
