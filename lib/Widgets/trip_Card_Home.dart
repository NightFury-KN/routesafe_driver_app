import 'package:flutter/material.dart';
import 'package:routesafe_driver_app/Screens/trip_page.dart';

class TripCard extends StatelessWidget {
  const TripCard({
    super.key,
    required this.mainTitle,
    required this.routeId,
    required this.routeName,
    required this.startTime,
    required this.status,
  });

  final String mainTitle;
  final String routeName;
  final String routeId;
  final TimeOfDay startTime;
  final String status;
  final double normalFontsize = 14;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      padding: const EdgeInsets.all(15),
      width: 880,
      height: 165, // spacing inside the card
      decoration: BoxDecoration(
        color: const Color(0xFFFFF5E3),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text(mainTitle, style: TextStyle(fontWeight: FontWeight.bold)),
              SizedBox(height: 5),
              Row(
                children: [
                  Text(
                    routeName,
                    style: TextStyle(
                      fontWeight: FontWeight.normal,
                      fontSize: normalFontsize,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Text("|", style: TextStyle(fontSize: normalFontsize)),
                  const SizedBox(width: 6),
                  Text(
                    routeId,
                    style: TextStyle(
                      fontWeight: FontWeight.normal,
                      fontSize: normalFontsize,
                    ),
                  ),
                ],
              ),
              Text(
                ("Start Time : " + (startTime.format(context))),
                style: TextStyle(
                  fontWeight: FontWeight.normal,
                  fontSize: normalFontsize,
                ),
              ),
              Text(
                ("Status : $status"),
                style: TextStyle(
                  fontWeight: FontWeight.normal,
                  fontSize: normalFontsize,
                ),
              ),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              FilledButton(
                style: ButtonStyle(
                  backgroundColor: WidgetStateProperty.all(
                    const Color.fromARGB(255, 10, 228, 28),
                  ),
                  foregroundColor: WidgetStatePropertyAll(Colors.black),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => TripPage(
                        mainTitle: mainTitle,
                        routeId: routeId,
                        routeName: routeName,
                        startTime: startTime,
                      ),
                    ),
                  );
                },
                child: Text("Start Trip"),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
