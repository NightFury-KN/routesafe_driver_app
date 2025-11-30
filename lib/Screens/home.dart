import 'package:flutter/material.dart';
import 'package:routesafe_driver_app/Widgets/quick_action_button.dart';
import 'package:routesafe_driver_app/Widgets/trip_Card_Home.dart';
import '../Widgets/appBar.dart';

final List<String> Icons = [
  'assets/Icons/contschl.png',
  'assets/Icons/emergency.png',
  'assets/Icons/techsup.png',
  'assets/Icons/settings.png',
];

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  final String homeTitle = "Today's Trips";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: Appbarwidget(title: homeTitle),

      body: HomeContent(),
    );
  }
}

class HomeContent extends StatelessWidget {
  const HomeContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: EdgeInsets.only(top: 20, left: 10, right: 10, bottom: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TripCard(
                mainTitle: "Morning Trip",
                routeName: "Route A",
                routeId: "000A1",
                startTime: TimeOfDay(hour: 12, minute: 30),
                status: "status",
              ),
              TripCard(
                mainTitle: "Evening Trip",
                routeId: "000A2",
                routeName: "routeName",
                startTime: TimeOfDay.now(),
                status: "status",
              ),
            ],
          ),
        ),
       Container(
  padding: const EdgeInsets.only(top: 10, left: 30, right: 10, bottom: 20),
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      // Title stays left
      const Text(
        "Quick Actions",
        style: TextStyle(fontSize: 20),
      ),

      const SizedBox(height: 15),

      // Buttons centered as a block
      Center(
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                QuickActionButton(
                    imageicon: Icons[0], buttonName: 'Contact Admin'),
                const SizedBox(width: 16),
                QuickActionButton(
                    imageicon: Icons[1], buttonName: 'Call Emergency'),
              ],
            ),

            const SizedBox(height: 15),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                QuickActionButton(
                    imageicon: Icons[2], buttonName: 'Tech Support'),
                const SizedBox(width: 16),
                QuickActionButton(
                    imageicon: Icons[3], buttonName: 'Settings'),
              ],
            ),
          ],
        ),
      ),
    ],
  ),
)

      ],
    );
  }
}
