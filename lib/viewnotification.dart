// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:shared_preferences/shared_preferences.dart';
//
// void main() {
//   runApp(const viewnotification());
// }
//
// class viewnotification extends StatelessWidget {
//   const viewnotification({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'View Notifications',
//       theme: ThemeData(
//         primarySwatch: Colors.deepOrange,
//       ),
//       home: const ViewNotificationPage(title: 'Notifications'),
//     );
//   }
// }
//
// class ViewNotificationPage extends StatefulWidget {
//   const ViewNotificationPage({super.key, required this.title});
//   final String title;
//
//   @override
//   State<ViewNotificationPage> createState() => _ViewNotificationPageState();
// }
//
// class _ViewNotificationPageState extends State<ViewNotificationPage> {
//   List<String> notificationIds = [];
//   List<String> notificationDates = [];
//   List<String> notificationContents = [];
//   bool isLoading = true;
//
//   @override
//   void initState() {
//     super.initState();
//     fetchNotifications();
//   }
//
//   Future<void> fetchNotifications() async {
//     List<String> ids = [];
//     List<String> dates = [];
//     List<String> contents = [];
//
//     try {
//       final pref = await SharedPreferences.getInstance();
//       String? ip = pref.getString("url");
//
//       // Check if the IP is not null
//       if (ip != null && ip.isNotEmpty) {
//         String url = "$ip/student_view_notification";
//
//         var response = await http.post(Uri.parse(url), body: {});
//
//         // Check if response is valid
//         if (response.statusCode == 200) {
//           var jsonData = json.decode(response.body);
//
//           if (jsonData['task'] == 'ok') {
//             var notifications = jsonData['data'];
//             for (var notification in notifications) {
//               ids.add(notification['id'].toString());
//               dates.add(notification['date'].toString());
//               contents.add(notification['notification'].toString());
//             }
//
//             setState(() {
//               notificationIds = ids;
//               notificationDates = dates;
//               notificationContents = contents;
//               isLoading = false;
//             });
//           } else {
//             throw Exception('Error fetching notifications');
//           }
//         } else {
//           throw Exception('Server Error: ${response.statusCode}');
//         }
//       } else {
//         throw Exception('URL is null or empty');
//       }
//     } catch (e) {
//       print("Error fetching notifications: $e");
//       setState(() {
//         isLoading = false;
//       });
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text(
//           "Notifications",
//           style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
//         ),
//         backgroundColor: Colors.blue,
//         centerTitle: true,
//       ),
//       body: isLoading
//           ? const Center(child: CircularProgressIndicator())
//           : notificationIds.isEmpty
//           ? const Center(child: Text('No notifications available'))
//           : ListView.builder(
//         itemCount: notificationIds.length,
//         padding: const EdgeInsets.all(16.0),
//         itemBuilder: (BuildContext context, int index) {
//           return NotificationCard(
//             date: notificationDates[index],
//             content: notificationContents[index],
//           );
//         },
//       ),
//     );
//   }
// }
//
// class NotificationCard extends StatelessWidget {
//   final String date;
//   final String content;
//
//   const NotificationCard({
//     Key? key,
//     required this.date,
//     required this.content,
//   }) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return Card(
//       elevation: 6,
//       margin: const EdgeInsets.symmetric(vertical: 10),
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.circular(12),
//       ),
//       child: Padding(
//         padding: const EdgeInsets.all(20),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // Date
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 const Text(
//                   "Date:",
//                   style: TextStyle(
//                     fontSize: 16,
//                     fontWeight: FontWeight.bold,
//                     color: Colors.black54,
//                   ),
//                 ),
//                 Text(
//                   date,
//                   style: const TextStyle(
//                     fontSize: 16,
//                     color: Colors.black38,
//                   ),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 10),
//             // Notification content
//             Text(
//               content,
//               style: const TextStyle(
//                 fontSize: 18,
//                 color: Colors.black87,
//               ),
//               textAlign: TextAlign.justify,
//             ),
//             const SizedBox(height: 20),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
//


import 'dart:convert';
import 'package:digipass/QR.dart';
import 'package:digipass/home.dart';
import 'package:digipass/payment.dart';
import 'package:digipass/sstudsendcomplaint.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const viewnotification());
}

class viewnotification extends StatelessWidget {
  const viewnotification({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'View Notifications',
      theme: ThemeData(
        primarySwatch: Colors.deepOrange,
      ),
      home: const ViewNotificationPage(title: 'Notifications'),
    );
  }
}

class ViewNotificationPage extends StatefulWidget {
  const ViewNotificationPage({super.key, required this.title});
  final String title;

  @override
  State<ViewNotificationPage> createState() => _ViewNotificationPageState();
}

class _ViewNotificationPageState extends State<ViewNotificationPage> {
  List<String> notificationIds = [];
  List<String> notificationDates = [];
  List<String> notificationContents = [];
  List<String> condition = [];
  bool isLoading = true;
  int _selectedIndex = 3; // Default to Notifications tab

  @override
  void initState() {
    super.initState();
    fetchNotifications();
  }

  Future<void> fetchNotifications() async {
    List<String> ids = [];
    List<String> dates = [];
    List<String> contents = [];
    List<String> condition = [];

    try {
      final pref = await SharedPreferences.getInstance();
      String? ip = pref.getString("url");

      if (ip != null && ip.isNotEmpty) {
        String url = "$ip/student_view_notification";

        var response = await http.post(Uri.parse(url), body: {
          "lid": pref.getString("lid").toString(),
        });

        if (response.statusCode == 200) {
          var jsonData = json.decode(response.body);

          if (jsonData['status'] == 'ok') {
            var notifications = jsonData['data'];

            if (notifications != null && notifications.isNotEmpty) {
              for (var notification in notifications) {
                ids.add(notification['id'].toString());
                dates.add(notification['date'].toString());
                contents.add(notification['notification'].toString());
                condition.add(notification['condition'].toString());
              }

              setState(() {
                notificationIds = ids;
                notificationDates = dates;
                notificationContents = contents;
                this.condition = condition;
                isLoading = false;
              });
            } else {
              // Handle the case when there are no notifications
              setState(() {
                isLoading = false;
              });
            }
          } else {
            throw Exception('Error fetching notifications');
          }
        } else {
          throw Exception('Server Error: ${response.statusCode}');
        }
      } else {
        throw Exception('URL is null or empty');
      }
    } catch (e) {
      print("Error fetching notifications: $e");
      setState(() {
        isLoading = false;
      });
    }
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });

    switch (index) {
      case 0:
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => UserHome()),
        );
        break;
      case 1:
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => stud_complaint()),
        );
        break;
      case 2:
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => ViewPaymentApp()),
        );
        break;
      case 3:
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => viewnotification()),
        );
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDF6E3),
      appBar: AppBar(
        title: const Text(
          "Notifications",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF2E4057),
        centerTitle: true,
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : notificationIds.isEmpty
          ? const Center(child: Text('No notifications available'))
          : ListView.builder(
        itemCount: notificationIds.length,
        padding: const EdgeInsets.all(16.0),
        itemBuilder: (BuildContext context, int index) {
          return NotificationCard(
            date: notificationDates[index],
            content: notificationContents[index],
            condition: condition[index],
          );
        },
      ),
      bottomNavigationBar: _buildBottomNavigationBar(),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => QRPage(title: '')),
          );
        },
        child: Icon(Icons.qr_code_scanner, size: 36),
        backgroundColor: const Color(0xFFC27D2D),
        elevation: 6,
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }

  Widget _buildBottomNavigationBar() {
    return BottomAppBar(
      shape: CircularNotchedRectangle(),
      notchMargin: 8,
      color:const Color(0xFF2E4057),
      child: Container(
        height: 60,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _buildStyledIconButton(Icons.home_outlined, "Home", 0),
            _buildStyledIconButton(Icons.feedback_outlined, "Complaint", 1),
            SizedBox(width: 40),
            _buildStyledIconButton(Icons.payment_outlined, "Payment", 2),
            _buildStyledIconButton(Icons.notifications_outlined, "Notifications", 3),
          ],
        ),
      ),
    );
  }

  Widget _buildStyledIconButton(IconData icon, String label, int index) {
    final isSelected = _selectedIndex == index;
    return InkWell(
      onTap: () => _onItemTapped(index),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            isSelected ? _getFilledIcon(icon) : icon,
            color: isSelected ?const Color(0xFFC27D2D) : Colors.white,
            size: 20,
          ),
          Text(
            label,
            style: TextStyle(
              color: isSelected ?const Color(0xFFC27D2D) : Colors.white,
              fontSize: 12,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            ),
          ),
          if (isSelected)
            Container(
              margin: EdgeInsets.only(top: 4),
              width: 6,
              height: 6,
                 decoration: BoxDecoration(
                  color: const Color(0xFFC27D2D),
                  shape: BoxShape.circle,
                 ),
            ),
        ],
      ),
    );
  }

  IconData _getFilledIcon(IconData outlinedIcon) {
    switch (outlinedIcon) {
      case Icons.home_outlined:
        return Icons.home;
      case Icons.feedback_outlined:
        return Icons.feedback;
      case Icons.payment_outlined:
        return Icons.payment;
      case Icons.notifications_outlined:
        return Icons.notifications;
      default:
        return outlinedIcon;
    }
  }
}

class NotificationCard extends StatelessWidget {
  final String date;
  final String content;
  final String condition;

  const NotificationCard({
    Key? key,
    required this.date,
    required this.content,
    required this.condition,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 6,
      margin: const EdgeInsets.symmetric(vertical: 10),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  condition,
                  style: const TextStyle(
                    fontSize: 18,
                    color: Colors.black87,
                  ),
                  textAlign: TextAlign.justify,
                ),
                const SizedBox(height: 20),

                const Text(
                  "Date:",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black54,
                  ),
                ),
                Text(
                  date,
                  style: const TextStyle(
                    fontSize: 16,
                    color: Colors.black38,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              content,
              style: const TextStyle(
                fontSize: 18,
                color: Colors.black87,
              ),
              textAlign: TextAlign.justify,
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}


