import 'dart:convert';
import 'package:digipass/QrScan.dart';
import 'package:digipass/staffsendcomplaint.dart';
import 'package:digipass/viewstuddemo.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:digipass/staffviewnotification.dart';


class Viewrefundrequest extends StatelessWidget {
  const Viewrefundrequest({super.key});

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
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchNotifications();
  }

  Future<void> fetchNotifications() async {
    List<String> ids = [];
    List<String> dates = [];
    List<String> contents = [];

    try {
      final pref = await SharedPreferences.getInstance();
      String? ip = pref.getString("url");

      // Check if the IP is not null
      if (ip != null && ip.isNotEmpty) {
        String url = ip+"/view_refund_request";

        var response = await http.post(Uri.parse(url), body: {
          "lid": pref.getString("lid").toString(),
        });

        // Check if response is valid
        if (response.statusCode == 200) {
          var jsonData = json.decode(response.body);

          if (jsonData['task'] == 'ok') {
            var notifications = jsonData['data'];
            for (var notification in notifications) {
              ids.add(notification['id'].toString());
              dates.add(notification['date'].toString());
              contents.add(notification['name'].toString());
            }

            setState(() {
              notificationIds = ids;
              notificationDates = dates;
              notificationContents = contents;
              isLoading = false;
            });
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Notifications",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.blue,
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
          );
        },
      ),
      bottomNavigationBar:BottomAppBar(
          shape:CircularNotchedRectangle(),
          color:Colors.teal,
          child:Container(
              height: 90,
              child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                      icon:Icon(Icons.home_outlined,color: Colors.white,size: 28),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => ViewStudentsPage()),
                        );

                      },
                    ),
                    IconButton(
                      icon:Icon(Icons.send_to_mobile_outlined,color: Colors.white,size: 28),
                      onPressed: () {


                      },
                    ),
                    IconButton(
                      icon:Icon(Icons.notifications_outlined, color: Colors.white,size: 28),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => Viewstaffnotification()),
                        );
                      },
                    ),

                    IconButton(
                      icon:Icon(Icons.error_outline, color: Colors.white,size: 28),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => ComplaintScreen()),
                        );

                      },
                    ),
                    IconButton(
                      icon:Icon(Icons.fact_check_outlined, color: Colors.white,size: 28),
                      onPressed: () {


                      },
                    ),
                  ]
              )
          )
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => QRScannerPage()),
          );
        },
        backgroundColor: Colors.blue.shade700,
        child: const Icon(Icons.qr_code_scanner, size: 30, color: Colors.white),
        elevation: 6,
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }
}

class NotificationCard extends StatelessWidget {
  final String date;
  final String content;

  const NotificationCard({
    Key? key,
    required this.date,
    required this.content,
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
            // Date
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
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
                    color: Colors.deepOrange,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            // Notification content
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

