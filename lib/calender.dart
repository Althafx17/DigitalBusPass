//
// import 'package:flutter/material.dart';
// import 'package:intl/intl.dart';
// import 'package:table_calendar/table_calendar.dart';
//
// class Attendance {
//   final String date;
//   String amStatus; // "Present" or "Absent"
//   String pmStatus; // "Present" or "Absent"
//
//   Attendance({
//     required this.date,
//     this.amStatus = "Absent",
//     this.pmStatus = "Absent",
//   });
// }
//
// class AttendanceCalendar extends StatefulWidget {
//   @override
//   _AttendanceCalendarState createState() => _AttendanceCalendarState();
// }
//
// class _AttendanceCalendarState extends State<AttendanceCalendar> {
//   late Map<String, Attendance> _attendanceMap;
//   late DateTime _focusedDay;
//
//   @override
//   void initState() {
//     super.initState();
//     _attendanceMap = {};
//     _focusedDay = DateTime.now();
//     _initializeAttendance();
//   }
//
//   void _initializeAttendance() {
//     // Initialize attendance for the last 30 days
//     for (int i = 0; i < 30; i++) {
//       final date = DateTime.now().subtract(Duration(days: i));
//       _attendanceMap[DateFormat('yyyy-MM-dd').format(date)] = Attendance(
//         date: DateFormat('yyyy-MM-dd').format(date),
//         amStatus: (i % 2 == 0) ? "Present" : "Absent", // Example status
//         pmStatus: (i % 2 != 0) ? "Present" : "Absent", // Example status
//       );
//     }
//   }
//
//   Widget _buildAttendanceDots(String date) {
//     final attendance = _attendanceMap[date];
//
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: [
//         Container(
//           width: 6,
//           height: 6,
//           decoration: BoxDecoration(
//             shape: BoxShape.circle,
//             color: attendance?.amStatus == "Present" ? Colors.green : Colors.red,
//           ),
//         ),
//         SizedBox(width: 4),
//         Container(
//           width: 6,
//           height: 6,
//           decoration: BoxDecoration(
//             shape: BoxShape.circle,
//             color: attendance?.pmStatus == "Present" ? Colors.green : Colors.red,
//           ),
//         ),
//       ],
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFFDF6E3),
//       appBar: AppBar(
//         backgroundColor: const Color(0xFF2E4057), // Matches the color theme from your design
//         title: Text("ATTENDENCE"),
//         centerTitle: true,
//       ),
//       body: Container(
//         padding: const EdgeInsets.all(8.0),
//         child: TableCalendar(
//           focusedDay: _focusedDay,
//           firstDay: DateTime.now().subtract(Duration(days: 30)),
//           lastDay: DateTime.now(),
//           calendarBuilders: CalendarBuilders(
//             defaultBuilder: (context, day, focusedDay) {
//               final dateString = DateFormat('yyyy-MM-dd').format(day);
//               return Container(
//                 margin: EdgeInsets.all(4.0),
//                 padding: EdgeInsets.symmetric(vertical: 4.0),
//                 decoration: BoxDecoration(
//                   border: Border.all(color: Colors.grey),
//                   borderRadius: BorderRadius.circular(8.0),
//                 ),
//                 child: Column(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Text(
//                       DateFormat('d').format(day),
//                       style: TextStyle(
//                         fontSize: 16,
//                         fontWeight: FontWeight.bold,
//                         color: day.weekday == DateTime.saturday || day.weekday == DateTime.sunday
//                             ? Colors.orange // Highlight weekends
//                             : Colors.black,
//                       ),
//                     ),
//                     SizedBox(height: 4),
//                     _buildAttendanceDots(dateString),
//                   ],
//                 ),
//               );
//             },
//           ),
//           onDaySelected: (selectedDay, focusedDay) {
//             setState(() {
//               _focusedDay = focusedDay;
//             });
//           },
//           calendarStyle: CalendarStyle(
//             todayDecoration: BoxDecoration(
//               color: Colors.orange,
//               shape: BoxShape.circle,
//             ),
//             selectedDecoration: BoxDecoration(
//               color: Colors.blue,
//               shape: BoxShape.circle,
//             ),
//           ),
//           headerStyle: HeaderStyle(
//             formatButtonVisible: false,
//             titleCentered: true,
//             leftChevronVisible: true,
//             rightChevronVisible: true,
//           ),
//         ),
//       ),
//     );
//   }
// }
//
// void main() {
//   runApp(MaterialApp(
//     home: AttendanceCalendar(),
//     debugShowCheckedModeBanner: false,
//   ));
// }
//
//

import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:http/http.dart' as http;

class Attendance {
  final String date;
  String amStatus; // "Present" or "Absent"
  String pmStatus; // "Present" or "Absent"

  Attendance({
    required this.date,
    this.amStatus = "Absent",
    this.pmStatus = "Absent",
  });

  factory Attendance.fromJson(Map<String, dynamic> json) {
    return Attendance(
      date: json['date'],
      amStatus: json['amStatus'] ?? "Absent",
      pmStatus: json['pmStatus'] ?? "Absent",
    );
  }
}

class AttendanceCalendar extends StatefulWidget {
  @override
  _AttendanceCalendarState createState() => _AttendanceCalendarState();
}

class _AttendanceCalendarState extends State<AttendanceCalendar> {
  late Map<String, Attendance> _attendanceMap;
  late DateTime _focusedDay;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _attendanceMap = {};
    _focusedDay = DateTime.now();
    _fetchAttendanceData();
  }

  Future<void> _fetchAttendanceData() async {
    // try {
      // Replace with your backend API URL
      final sh = await SharedPreferences.getInstance();
      var url = sh.getString("url").toString();
      final String apiUrl = url+'student_view_attendance';
      final String studentId = sh.getString("lid").toString(); // Replace with the actual student ID

      final response = await http.post(
        Uri.parse(apiUrl),
        body: {'student_id': studentId.toString()},
      );

      if (response.statusCode == 200) {
        final responseData = json.decode(response.body);

        if (responseData['status'] == 'ok') {
          final List<dynamic> attendanceList = responseData['data'];
          print(responseData['data']);
          setState(() {
            // _attendanceMap = responseData['data'];
            _attendanceMap = {
              for (var record in attendanceList)
                record['date']: Attendance.fromJson(record)
            };
            _isLoading = false;
          });
        } else {
          throw Exception('Failed to fetch attendance: ${responseData['message']}');
        }
      } else {
        throw Exception('Failed to fetch attendance data');
      }
    // } catch (e) {
    //   setState(() {
    //     _isLoading = false;
    //   });
    //   ScaffoldMessenger.of(context).showSnackBar(
    //     SnackBar(content: Text('Error fetching attendance: $e')),
    //   );
    // }
  }

  Widget _buildAttendanceDots(String date) {
    final attendance = _attendanceMap[date];

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 6,
          height: 6,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: attendance?.amStatus == "Present" ? Colors.green : Colors.red,
          ),
        ),
        SizedBox(width: 4),
        Container(
          width: 6,
          height: 6,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: attendance?.pmStatus == "Present" ? Colors.green : Colors.red,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDF6E3),
      appBar: AppBar(
        backgroundColor: const Color(0xFF2E4057),
        title: Text("ATTENDANCE"),
        centerTitle: true,
      ),
      body: _isLoading
          ? Center(child: CircularProgressIndicator())
          : Container(
        padding: const EdgeInsets.all(8.0),
        child: TableCalendar(
          focusedDay: _focusedDay,
          firstDay: DateTime(2023, 12, 15),
            lastDay: DateTime.now(),
          calendarBuilders: CalendarBuilders(
            defaultBuilder: (context, day, focusedDay) {
              final dateString = DateFormat('yyyy-MM-dd').format(day);
              return Container(
                margin: EdgeInsets.all(4.0),
                padding: EdgeInsets.symmetric(vertical: 4.0),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                  borderRadius: BorderRadius.circular(8.0),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      DateFormat('d').format(day),
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: day.weekday == DateTime.saturday || day.weekday == DateTime.sunday
                            ? Colors.orange
                            : Colors.black,
                      ),
                    ),
                    SizedBox(height: 4),
                    _buildAttendanceDots(dateString),
                  ],
                ),
              );
            },
          ),
          onDaySelected: (selectedDay, focusedDay) {
            setState(() {
              _focusedDay = focusedDay;
            });
          },
          calendarStyle: CalendarStyle(
            todayDecoration: BoxDecoration(
              color: Colors.orange,
              shape: BoxShape.circle,
            ),
            selectedDecoration: BoxDecoration(
              color: Colors.blue,
              shape: BoxShape.circle,
            ),
          ),
          headerStyle: HeaderStyle(
            formatButtonVisible: false,
            titleCentered: true,
            leftChevronVisible: true,
            rightChevronVisible: true,
          ),
        ),
      ),
    );
  }
}

void main() {
  runApp(MaterialApp(
    home: AttendanceCalendar(),
    debugShowCheckedModeBanner: false,
  ));
}
