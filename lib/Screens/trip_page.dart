import 'package:flutter/material.dart';
import 'package:routesafe_driver_app/Widgets/action_button.dart';
import 'package:routesafe_driver_app/Widgets/appBar.dart';
import 'package:routesafe_driver_app/utils/navigation.dart';

enum ButtonColorType { yellow, blue, red }

extension ButtonColorExtension on ButtonColorType {
  Color get color {
    switch (this) {
      case ButtonColorType.yellow:
        return const Color(0xFFFFE524);
      case ButtonColorType.blue:
        return const Color(0xFF5BFAD5);
      case ButtonColorType.red:
        return const Color.fromARGB(255, 226, 11, 11);
    }
  }
}

class TripPage extends StatefulWidget {
  const TripPage({
    super.key,
    required this.mainTitle,
    required this.routeId,
    required this.routeName,
    required this.startTime,
  });
  final String mainTitle;
  final String routeName;
  final String routeId;
  final TimeOfDay startTime;

  @override
  State<TripPage> createState() => _TripPageState();
}

class _TripPageState extends State<TripPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: Appbarwidget(title: "Active Trip"),
      body: Trippagecontent(
        mainTitle: widget.mainTitle,
        routeId: widget.routeId,
        routeName: widget.routeName,
        startTime: widget.startTime,
      ),
    );
  }
}

class Trippagecontent extends StatefulWidget {
  final String mainTitle;
  final String routeName;
  final String routeId;
  final TimeOfDay startTime;

  const Trippagecontent({
    super.key,
    required this.mainTitle,
    required this.routeId,
    required this.routeName,
    required this.startTime,
  });

  @override
  State<Trippagecontent> createState() => _TrippagecontentState();
}

class _TrippagecontentState extends State<Trippagecontent> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.all(10),
            child: Text(
              '${widget.mainTitle} - ${widget.routeName}',
              style: TextStyle(fontWeight: FontWeight.w700),
            ),
          ),
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(color: const Color(0xFFFFF5E3)),
            child: Column(
              children: [
                Align(
                  alignment: AlignmentGeometry.topLeft,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Routename - ${widget.routeId}'),
                      Text('Title - ${widget.routeName}'),
                      Text('Start time - ${widget.startTime.format(context)}'),
                      SizedBox(height: 10),
                      
                    ],
                  ),
                ),
                Wrap(
                      spacing: 10, // horizontal space
                      runSpacing: 10,
                      alignment: WrapAlignment.center, // vertical space when wrapping
                      children: [
                        ActionButton(
                          buttonColor: ButtonColorType.yellow.color,
                          onTap: () => Appnavigator.toAttendacePage(context),
                          title: "Open Attendance",
                        ),
                        ActionButton(
                          buttonColor: ButtonColorType.blue.color,
                          onTap: () => Appnavigator.toRoutePage(context),
                          title: "View Route",
                        ),
                        
                      ],
                    ),
                    SizedBox(height: 20,),
                    FilledButton(
                      style: ButtonStyle(
                        backgroundColor: WidgetStateProperty.all( const Color(0xFF9CFF67))
                      ),
                      onPressed: () {
                      
                    }, child: Text("Start Trip",
                    style: TextStyle(
                      foreground: Paint()..color = Colors.black,
                    ),))
              ],
            ),
          ),
        ],
      ),
    );
  }
}
