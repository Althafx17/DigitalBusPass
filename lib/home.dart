// import 'package:digipass/payment.dart';
// import 'package:digipass/sendcomplaints.dart';
// import 'package:digipass/sstudsendcomplaint.dart';
// import 'package:digipass/track.dart';
// import 'package:flutter/material.dart';
// import 'package:digipass/view_prof_new.dart';
// import 'package:digipass/viewnotification.dart';
// import 'package:digipass/payment.dart';
// import 'package:url_launcher/url_launcher.dart';
// import 'QR.dart';
// import 'calender.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
// import 'map.dart';
// import 'dart:convert';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
// import 'dart:convert';
//
//
// class UserHome extends StatefulWidget {
//   const UserHome({super.key});
//
//   @override
//   State<UserHome> createState() => _UserHomeState();
// }
//
//
//
// class _UserHomeState extends State<UserHome> {
//   int _selectedIndex = 0;
//   String busRoute = 'BUSROUTE';
//   String qr = 'qr';
//   String name = 'name';
//   String email = 'email';
//   String phone = 'phone';
//   String admissions = 'admissions';
//   String address = 'address';
//   String department = 'department';
//   String batch = 'batch';
//   String image = 'photo';
//
//   @override
//   void initState() {
//     super.initState();
//     fetchData();
//   }
//
//   void _onItemTapped(int index) {
//     setState(() {
//       _selectedIndex = index;
//     });
//
//     switch (index) {
//       case 0:
//       // Home action, already on it
//         break;
//       case 1:
//         Navigator.push(
//           context,
//           MaterialPageRoute(builder: (context) => stud_complaint()),
//         );
//         // ScaffoldMessenger.of(context).showSnackBar(
//         //   SnackBar(content: Text("Complaint feature is under development")),
//         // );
//         break;
//       case 2:
//         Navigator.push(
//           context,
//           MaterialPageRoute(builder: (context) => ViewPaymentApp()),
//         );
//         break;
//       case 3:
//         Navigator.push(
//           context,
//           MaterialPageRoute(builder: (context) => viewnotification()),
//         );
//         break;
//     }
//   }
//
//   void fetchData() async {
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     String url = prefs.getString('url') ?? '';
//     String lid = prefs.getString('lid') ?? '';
//     final responseUrl = Uri.parse("$url/student_view_profile");
//
//     try {
//       final response = await http.post(responseUrl, body: {'lid': lid});
//       if (response.statusCode == 200) {
//         final data = jsonDecode(response.body);
//         if (data['status'] == 'ok') {
//           setState(() {
//             busRoute = data['BUSROUTE'].toString(); // Ensure this is a string
//             email = data['email'].toString();
//             name = data['name'].toString();
//             phone = data['phone'].toString();
//             admissions = data['admissions'].toString();
//             address = data['address'].toString();
//             department = data['department'].toString();
//             batch = data['batch'].toString();
//             qr = "${prefs.getString('imgurl2') ?? ''}${data['qr']}";
//             image = "${prefs.getString('imgurl2') ?? ''}${data['photo']}";
//           });
//         } else {
//           Fluttertoast.showToast(msg: 'Not Found');
//         }
//       } else {
//         Fluttertoast.showToast(msg: 'Network Error');
//       }
//     } catch (e) {
//       Fluttertoast.showToast(msg: e.toString());
//     }
//   }
//
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: Column(
//         children: [
//           // Top Navbar with "DIGI-PASS" and Profile Icon
//           Container(
//             padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20), // Adjusted vertical padding
//             decoration: BoxDecoration(
//               color: Colors.blue.shade800,
//               borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
//               boxShadow: [
//                 BoxShadow(
//                   color: Colors.black26,
//                   blurRadius: 8,
//                   offset: Offset(0, 4),
//                 ),
//               ],
//             ),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Text(
//                   "DIGI-PASS",
//                   style: TextStyle(
//                     color: Colors.white,
//                     fontSize: 24,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//                 GestureDetector(
//                   onTap: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(builder: (context) => UserProfile(title: '')),
//                     );
//                   },
//                   child:CircleAvatar(
//                     backgroundImage: NetworkImage(image),
//                     radius: 50,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           // Centered Status Rectangle
//           Padding(
//             padding: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 16.0),
//             child: Container(
//               width: double.infinity,
//               height: 100,
//               decoration: BoxDecoration(
//                 color: Colors.blueAccent.withOpacity(0.1),
//                 borderRadius: BorderRadius.circular(16),
//                 boxShadow: [
//                   BoxShadow(
//                     color: Colors.black12,
//                     blurRadius: 8,
//                     offset: Offset(0, 4),
//                   ),
//                 ],
//               ),
//               child: Center(
//                 child: Column(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Text(
//                       "Remaining Travel Days",
//                       style: TextStyle(fontSize: 18, color: Colors.blue),
//                     ),
//                     SizedBox(height: 10),
//                     Text(
//                       "5 Days | ₹100",
//                       style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.black),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//           // Vertical layout for Calendar and Where is My Bus icons at the left top
//           Expanded(
//             child: Padding(
//               padding: const EdgeInsets.all(16),
//               child: Row(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   // Column with Calendar and Where is My Bus icons
//                   Column(
//                     children: [
//                       _buildCalendarIcon(),
//                       SizedBox(height: 20), // Space between the icons
//                       _buildBusIcon(),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//       bottomNavigationBar: _buildBottomNavigationBar(),
//       floatingActionButton: FloatingActionButton(
//         onPressed: () {
//           Navigator.push(context, MaterialPageRoute(builder: (context) => QRPage(title: '')));
//         },
//         child: Icon(Icons.qr_code_scanner, size: 36),
//         backgroundColor: Colors.blue,
//         elevation: 6,
//       ),
//       floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
//
//
//
//     );
//
//
//
//   }
//
//   // Bottom Navigation Bar with Home, Complaint, Payment, and Notifications Icons
//   Widget _buildBottomNavigationBar() {
//     return BottomAppBar(
//       shape: CircularNotchedRectangle(),
//       notchMargin: 8,
//       color: Colors.lightBlue,
//       child: Container(
//         height: 60,
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//           children: [
//             _buildOutlinedIconButton(Icons.home_outlined, "Home", 0),
//             _buildOutlinedIconButton(Icons.feedback_outlined, "Complaint", 1),
//             SizedBox(width: 40), // Space for FloatingActionButton
//             _buildOutlinedIconButton(Icons.payment_outlined, "Payment", 2),
//             _buildOutlinedIconButton(Icons.notifications_outlined, "Notifications", 3),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildOutlinedIconButton(IconData icon, String label, int index) {
//     return IconButton(
//       icon: Icon(icon, color: _selectedIndex == index ? Colors.black87 : Colors.white),
//       onPressed: () => _onItemTapped(index),
//       tooltip: label,
//     );
//   }
//
//   // Widget for Where is My Bus Icon with a Map Pin and Bus Symbol
//   Widget _buildBusIcon() {
//     return GestureDetector(
//       onTap: () async {
//         // Navigator.push(
//         //   context,
//         //   MaterialPageRoute(builder: (context) => track()),
//         // );
//         // ScaffoldMessenger.of(context).showSnackBar(
//         //   SnackBar(content: Text("Where is My Bus feature is under development")),
//         // );
//
//
//         final pref=await SharedPreferences.getInstance();
//
//         String ip= pref.getString("url").toString();
//         // String lid= pref.getString("lid").toString();
//
//         String url=ip+"stud_view_map";
//         print(url);
//         var data = await http.post(Uri.parse(url), body: {
//           'lid':pref.getString("lid").toString()
//         });
//
//         var jsondata = json.decode(data.body);
//         String status = jsondata['status'];
//
//         var lat = jsondata["latitude"];
//         var lon = jsondata["longitude"];
//
//
//         Uri googleMapsUrl = Uri.parse('https://www.google.com/maps/search/?api=1&query=$lat,$lon');
//
//         if (await canLaunchUrl(googleMapsUrl)) {
//           await launchUrl(googleMapsUrl, mode: LaunchMode.externalApplication);  // Use external app if possible
//         } else {
//           throw 'Could not launch $googleMapsUrl';
//         }
//         // List<String> schid_ = <String>[];
//         // List<String> Name_ = <String>[];
//         // List<String> type_ = <String>[];
//
//
//         print(status);
//
//
//
//
//
//       },
//       child: Container(
//         alignment: Alignment.center,
//         height: 100,
//         width: 100,
//         child: Stack(
//           alignment: Alignment.center,
//           children: [
//             Icon(Icons.location_searching_outlined, color: Colors.blue, size: 80), // Map pin icon
//             Positioned(
//               bottom: 18,
//               child: Icon(Icons.directions_bus, color: Colors.blue, size: 40), // Bus icon
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//
//   Widget _buildCalendarIcon() {
//     return GestureDetector(
//       onTap: () {
//         Navigator.push(
//           context,
//           MaterialPageRoute(builder: (context) => AttendanceCalendar()),
//         );
//       },
//       child: Container(
//         alignment: Alignment.center,
//         height: 100,
//         width: 100,
//         child: Stack(
//           alignment: Alignment.center,
//           children: [
//             Icon(Icons.edit_calendar_outlined, color: Colors.blue, size: 80),
//             // Calendar icon
//             Positioned(
//               bottom: 4,
//               right: 10,
//               child: Icon(Icons.access_time, color: Colors.blue,
//                   size: 34), // Clock icon
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
// }
//

//
// import 'package:digipass/payment.dart';
// import 'package:digipass/sendcomplaints.dart';
// import 'package:digipass/sstudsendcomplaint.dart';
// import 'package:digipass/track.dart';
// import 'package:flutter/material.dart';
// import 'package:digipass/view_prof_new.dart';
// import 'package:digipass/viewnotification.dart';
// import 'package:digipass/payment.dart';
// import 'package:url_launcher/url_launcher.dart';
// import 'QR.dart';
// import 'calender.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
// import 'map.dart';
// import 'dart:convert';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
// import 'dart:convert';
//
// class UserHome extends StatefulWidget {
//   const UserHome({super.key});
//
//   @override
//   State<UserHome> createState() => _UserHomeState();
// }
//
// class _UserHomeState extends State<UserHome> {
//   int _selectedIndex = 0;
//   String busRoute = 'BUSROUTE';
//   String qr = 'qr';
//   String name = 'name';
//   String email = 'email';
//   String phone = 'phone';
//   String admissions = 'admissions';
//   String address = 'address';
//   String department = 'department';
//   String batch = 'batch';
//   String image = 'photo';
//
//   @override
//   void initState() {
//     super.initState();
//     fetchData();
//   }
//
//   void _onItemTapped(int index) {
//     setState(() {
//       _selectedIndex = index;
//     });
//
//     switch (index) {
//       case 0:
//         break;
//       case 1:
//         Navigator.push(
//           context,
//           MaterialPageRoute(builder: (context) => stud_complaint()),
//         );
//         break;
//       case 2:
//         Navigator.push(
//           context,
//           MaterialPageRoute(builder: (context) => ViewPaymentApp()),
//         );
//         break;
//       case 3:
//         Navigator.push(
//           context,
//           MaterialPageRoute(builder: (context) => viewnotification()),
//         );
//         break;
//     }
//   }
//
//   void fetchData() async {
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     String url = prefs.getString('url') ?? '';
//     String lid = prefs.getString('lid') ?? '';
//     final responseUrl = Uri.parse("$url/student_view_profile");
//
//     try {
//       final response = await http.post(responseUrl, body: {'lid': lid});
//       if (response.statusCode == 200) {
//         final data = jsonDecode(response.body);
//         if (data['status'] == 'ok') {
//           setState(() {
//             busRoute = data['BUSROUTE'].toString();
//             email = data['email'].toString();
//             name = data['name'].toString();
//             phone = data['phone'].toString();
//             admissions = data['admissions'].toString();
//             address = data['address'].toString();
//             department = data['department'].toString();
//             batch = data['batch'].toString();
//             qr = "${prefs.getString('imgurl2') ?? ''}${data['qr']}";
//             image = "${prefs.getString('imgurl2') ?? ''}${data['photo']}";
//           });
//         } else {
//           Fluttertoast.showToast(msg: 'Not Found');
//         }
//       } else {
//         Fluttertoast.showToast(msg: 'Network Error');
//       }
//     } catch (e) {
//       Fluttertoast.showToast(msg: e.toString());
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: Column(
//         children: [
//           Container(
//             padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
//             decoration: BoxDecoration(
//               color: Colors.blue.shade800,
//               borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
//               boxShadow: [
//                 BoxShadow(
//                   color: Colors.black26,
//                   blurRadius: 8,
//                   offset: Offset(0, 4),
//                 ),
//               ],
//             ),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Text(
//                   "DIGI-PASS",
//                   style: TextStyle(
//                     color: Colors.white,
//                     fontSize: 24,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//                 GestureDetector(
//                   onTap: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(builder: (context) => UserProfile(title: '')),
//                     );
//                   },
//                   child: CircleAvatar(
//                     backgroundImage: NetworkImage(image),
//                     radius: 50,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           Padding(
//             padding: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 16.0),
//             child: Container(
//               width: double.infinity,
//               height: 100,
//               decoration: BoxDecoration(
//                 color: Colors.blueAccent.withOpacity(0.1),
//                 borderRadius: BorderRadius.circular(16),
//                 boxShadow: [
//                   BoxShadow(
//                     color: Colors.black12,
//                     blurRadius: 8,
//                     offset: Offset(0, 4),
//                   ),
//                 ],
//               ),
//               child: Center(
//                 child: Column(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Text(
//                       "Remaining Travel Days",
//                       style: TextStyle(fontSize: 18, color: Colors.blue),
//                     ),
//                     SizedBox(height: 10),
//                     Text(
//                       "5 Days | ₹100",
//                       style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.black),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//           Expanded(
//             child: Padding(
//               padding: const EdgeInsets.all(16),
//               child: Row(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Column(
//                     children: [
//                       _buildCalendarIcon(),
//                       SizedBox(height: 20),
//                       _buildBusIcon(),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//       bottomNavigationBar: _buildBottomNavigationBar(),
//       floatingActionButton: FloatingActionButton(
//         onPressed: () {
//           Navigator.push(context, MaterialPageRoute(builder: (context) => QRPage(title: '')));
//         },
//         child: Icon(Icons.qr_code_scanner, size: 36),
//         backgroundColor: Colors.blue,
//         elevation: 6,
//       ),
//       floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
//     );
//   }
//
//   Widget _buildBottomNavigationBar() {
//     return BottomAppBar(
//       shape: CircularNotchedRectangle(),
//       notchMargin: 8,
//       color: Colors.lightBlue.shade900,
//       child: Container(
//         height: 60,
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//           children: [
//             _buildStyledIconButton(Icons.home, "Home", 0),
//             _buildStyledIconButton(Icons.feedback, "Complaint", 1),
//             SizedBox(width: 40),
//             _buildStyledIconButton(Icons.payment, "Payment", 2),
//             _buildStyledIconButton(Icons.notifications, "Notifications", 3),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildStyledIconButton(IconData icon, String label, int index) {
//     final isSelected = _selectedIndex == index;
//     return Column(
//       mainAxisSize: MainAxisSize.min,
//       children: [
//         Icon(icon, color: isSelected ? Colors.yellow : Colors.white, size: 28),
//         Text(
//           label,
//           style: TextStyle(
//             color: isSelected ? Colors.yellow : Colors.white,
//             fontSize: 12,
//             fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
//           ),
//         ),
//         if (isSelected)
//           Container(
//             margin: EdgeInsets.only(top: 4),
//             width: 8,
//             height: 8,
//             decoration: BoxDecoration(
//               color: Colors.yellow,
//               shape: BoxShape.circle,
//             ),
//           ),
//       ],
//     );
//   }
//
//   Widget _buildBusIcon() {
//     return GestureDetector(
//       onTap: () async {
//         final pref = await SharedPreferences.getInstance();
//         String ip = pref.getString("url").toString();
//         String url = ip + "stud_view_map";
//         var data = await http.post(Uri.parse(url), body: {
//           'lid': pref.getString("lid").toString()
//         });
//
//         var jsondata = json.decode(data.body);
//         String status = jsondata['status'];
//
//         var lat = jsondata["latitude"];
//         var lon = jsondata["longitude"];
//
//         Uri googleMapsUrl = Uri.parse('https://www.google.com/maps/search/?api=1&query=$lat,$lon');
//
//         if (await canLaunchUrl(googleMapsUrl)) {
//           await launchUrl(googleMapsUrl, mode: LaunchMode.externalApplication);
//         } else {
//           throw 'Could not launch $googleMapsUrl';
//         }
//       },
//       child: Container(
//         alignment: Alignment.center,
//         height: 100,
//         width: 100,
//         child: Stack(
//           alignment: Alignment.center,
//           children: [
//             Icon(Icons.location_searching_outlined, color: Colors.blue, size: 80),
//             Positioned(
//               bottom: 18,
//               child: Icon(Icons.directions_bus, color: Colors.blue, size: 40),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildCalendarIcon() {
//     return GestureDetector(
//       onTap: () {
//         Navigator.push(
//           context,
//           MaterialPageRoute(builder: (context) => AttendanceCalendar()),
//         );
//       },
//       child: Container(
//         alignment: Alignment.center,
//         height: 100,
//         width: 100,
//         child: Stack(
//           alignment: Alignment.center,
//           children: [
//             Icon(Icons.edit_calendar_outlined, color: Colors.blue, size: 80),
//             Positioned(
//               bottom: 4,
//               right: 10,
//               child: Icon(Icons.access_time, color: Colors.blue, size: 34),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
//
//
// class _UserHomeState extends State<UserHome> {
//   int _selectedIndex = 0;
//
//   @override
//   void _onItemTapped(int index) {
//     setState(() {
//       _selectedIndex = index;
//     });
//
//     switch (index) {
//       case 0:
//       // Home icon: Do nothing as it's already on the current screen
//         break;
//       case 1:
//       // Complaint icon: Navigate to the complaint screen
//         Navigator.push(
//           context,
//           MaterialPageRoute(builder: (context) => stud_complaint()),
//         );
//         break;
//       case 2:
//       // Payment icon: Navigate to the payment screen
//         Navigator.push(
//           context,
//           MaterialPageRoute(builder: (context) => ViewPaymentApp()),
//         );
//         break;
//       case 3:
//       // Notifications icon: Navigate to the notifications screen
//         Navigator.push(
//           context,
//           MaterialPageRoute(builder: (context) => viewnotification()),
//         );
//         break;
//     }
//   }
//
//   // The rest of the code remains unchanged.
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: Column(
//         children: [
//           Container(
//             padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
//             decoration: BoxDecoration(
//               color: Colors.blue.shade800,
//               borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
//               boxShadow: [
//                 BoxShadow(
//                   color: Colors.black26,
//                   blurRadius: 8,
//                   offset: Offset(0, 4),
//                 ),
//               ],
//             ),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Text(
//                   "DIGI-PASS",
//                   style: TextStyle(
//                     color: Colors.white,
//                     fontSize: 24,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//                 GestureDetector(
//                   onTap: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(builder: (context) => UserProfile(title: '')),
//                     );
//                   },
//                   child: CircleAvatar(
//                     backgroundImage: NetworkImage(image),
//                     radius: 50,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           Padding(
//             padding: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 16.0),
//             child: Container(
//               width: double.infinity,
//               height: 100,
//               decoration: BoxDecoration(
//                 color: Colors.blueAccent.withOpacity(0.1),
//                 borderRadius: BorderRadius.circular(16),
//                 boxShadow: [
//                   BoxShadow(
//                     color: Colors.black12,
//                     blurRadius: 8,
//                     offset: Offset(0, 4),
//                   ),
//                 ],
//               ),
//               child: Center(
//                 child: Column(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Text(
//                       "Remaining Travel Days",
//                       style: TextStyle(fontSize: 18, color: Colors.blue),
//                     ),
//                     SizedBox(height: 10),
//                     Text(
//                       "5 Days | ₹100",
//                       style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.black),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//           Expanded(
//             child: Padding(
//               padding: const EdgeInsets.all(16),
//               child: Row(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Column(
//                     children: [
//                       _buildCalendarIcon(),
//                       SizedBox(height: 20),
//                       _buildBusIcon(),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//       bottomNavigationBar: _buildBottomNavigationBar(),
//       floatingActionButton: FloatingActionButton(
//         onPressed: () {
//           Navigator.push(context, MaterialPageRoute(builder: (context) => QRPage(title: '')));
//         },
//         child: Icon(Icons.qr_code_scanner, size: 36),
//         backgroundColor: Colors.blue,
//         elevation: 6,
//       ),
//       floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
//     );
//   }
//
//   Widget _buildBottomNavigationBar() {
//     return BottomAppBar(
//       shape: CircularNotchedRectangle(),
//       notchMargin: 8,
//       color: Colors.lightBlue.shade900,
//       child: Container(
//         height: 60,
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//           children: [
//             _buildStyledIconButton(Icons.home, "Home", 0),
//             _buildStyledIconButton(Icons.feedback, "Complaint", 1),
//             SizedBox(width: 40),
//             _buildStyledIconButton(Icons.payment, "Payment", 2),
//             _buildStyledIconButton(Icons.notifications, "Notifications", 3),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildStyledIconButton(IconData icon, String label, int index) {
//     final isSelected = _selectedIndex == index;
//     return Column(
//       mainAxisSize: MainAxisSize.min,
//       children: [
//         Icon(icon, color: isSelected ? Colors.yellow : Colors.white, size: 28),
//         Text(
//           label,
//           style: TextStyle(
//             color: isSelected ? Colors.yellow : Colors.white,
//             fontSize: 12,
//             fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
//           ),
//         ),
//         if (isSelected)
//           Container(
//             margin: EdgeInsets.only(top: 4),
//             width: 8,
//             height: 8,
//             decoration: BoxDecoration(
//               color: Colors.yellow,
//               shape: BoxShape.circle,
//             ),
//           ),
//       ],
//     );
//   }
//
// // Other methods for Calendar and Bus Icon remain unchanged.
// }
//
// import 'package:digipass/payment.dart';
// import 'package:digipass/sendcomplaints.dart';
// import 'package:digipass/sstudsendcomplaint.dart';
// import 'package:digipass/track.dart';
// import 'package:flutter/material.dart';
// import 'package:digipass/view_prof_new.dart';
// import 'package:digipass/viewnotification.dart';
// import 'package:digipass/payment.dart';
// import 'package:url_launcher/url_launcher.dart';
// import 'QR.dart';
// import 'calender.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
// import 'map.dart';
// import 'dart:convert';
// import 'package:fluttertoast/fluttertoast.dart';
//
// class UserHome extends StatefulWidget {
//   const UserHome({super.key});
//
//   @override
//   State<UserHome> createState() => _UserHomeState();
// }
//
// class _UserHomeState extends State<UserHome> {
//   int _selectedIndex = 0;
//   String busRoute = 'BUSROUTE';
//   String qr = 'qr';
//   String name = 'name';
//   String email = 'email';
//   String phone = 'phone';
//   String admissions = 'admissions';
//   String address = 'address';
//   String department = 'department';
//   String batch = 'batch';
//   String image = ''; // Make sure this is initialized properly.
//
//   @override
//   void initState() {
//     super.initState();
//     fetchData();
//   }
//
//   void _onItemTapped(int index) {
//     setState(() {
//       _selectedIndex = index;
//     });
//
//     switch (index) {
//       case 0:
//         break;
//       case 1:
//         Navigator.push(
//           context,
//           MaterialPageRoute(builder: (context) => stud_complaint()),
//         );
//         break;
//       case 2:
//         Navigator.push(
//           context,
//           MaterialPageRoute(builder: (context) => ViewPaymentApp()),
//         );
//         break;
//       case 3:
//         Navigator.push(
//           context,
//           MaterialPageRoute(builder: (context) => viewnotification()),
//         );
//         break;
//     }
//   }
//
//   void fetchData() async {
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     String url = prefs.getString('url') ?? '';
//     String lid = prefs.getString('lid') ?? '';
//     final responseUrl = Uri.parse("$url/student_view_profile");
//
//     try {
//       final response = await http.post(responseUrl, body: {'lid': lid});
//       if (response.statusCode == 200) {
//         final data = jsonDecode(response.body);
//         if (data['status'] == 'ok') {
//           setState(() {
//             busRoute = data['BUSROUTE'].toString();
//             email = data['email'].toString();
//             name = data['name'].toString();
//             phone = data['phone'].toString();
//             admissions = data['admissions'].toString();
//             address = data['address'].toString();
//             department = data['department'].toString();
//             batch = data['batch'].toString();
//             qr = "${prefs.getString('imgurl2') ?? ''}${data['qr']}";
//             image = "${prefs.getString('imgurl2') ?? ''}${data['photo']}";
//           });
//         } else {
//           Fluttertoast.showToast(msg: 'Not Found');
//         }
//       } else {
//         Fluttertoast.showToast(msg: 'Network Error');
//       }
//     } catch (e) {
//       Fluttertoast.showToast(msg: e.toString());
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: Column(
//         children: [
//           Container(
//             padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
//             decoration: BoxDecoration(
//               color: Colors.blue.shade800,
//               borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
//               boxShadow: [
//                 BoxShadow(
//                   color: Colors.black26,
//                   blurRadius: 8,
//                   offset: Offset(0, 4),
//                 ),
//               ],
//             ),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Text(
//                   "DIGI-PASS",
//                   style: TextStyle(
//                     color: Colors.white,
//                     fontSize: 24,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//                 GestureDetector(
//                   onTap: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(builder: (context) => UserProfile(title: '')),
//                     );
//                   },
//                   child: CircleAvatar(
//                     backgroundImage: NetworkImage(image),
//                     radius: 50,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           Padding(
//             padding: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 16.0),
//             child: Container(
//               width: double.infinity,
//               height: 100,
//               decoration: BoxDecoration(
//                 color: Colors.blueAccent.withOpacity(0.1),
//                 borderRadius: BorderRadius.circular(16),
//                 boxShadow: [
//                   BoxShadow(
//                     color: Colors.black12,
//                     blurRadius: 8,
//                     offset: Offset(0, 4),
//                   ),
//                 ],
//               ),
//               child: Center(
//                 child: Column(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Text(
//                       "Remaining Travel Days",
//                       style: TextStyle(fontSize: 18, color: Colors.blue),
//                     ),
//                     SizedBox(height: 10),
//                     Text(
//                       "5 Days | ₹100",
//                       style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.black),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//           Expanded(
//             child: Padding(
//               padding: const EdgeInsets.all(16),
//               child: Row(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Column(
//                     children: [
//                       _buildCalendarIcon(),
//                       SizedBox(height: 20),
//                       _buildBusIcon(),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//       bottomNavigationBar: _buildBottomNavigationBar(),
//       floatingActionButton: FloatingActionButton(
//         onPressed: () {
//           Navigator.push(context, MaterialPageRoute(builder: (context) => QRPage(title: '')));
//         },
//         child: Icon(Icons.qr_code_scanner, size: 36),
//         backgroundColor: Colors.blue,
//         elevation: 6,
//       ),
//       floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
//     );
//   }
//
//   Widget _buildBottomNavigationBar() {
//     return BottomAppBar(
//       shape: CircularNotchedRectangle(),
//       notchMargin: 8,
//       color: Colors.lightBlue.shade900,
//       child: Container(
//         height: 60,
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//           children: [
//             _buildStyledIconButton(Icons.home, "Home", 0),
//             _buildStyledIconButton(Icons.feedback, "Complaint", 1),
//             SizedBox(width: 40),
//             _buildStyledIconButton(Icons.payment, "Payment", 2),
//             _buildStyledIconButton(Icons.notifications, "Notifications", 3),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildStyledIconButton(IconData icon, String label, int index) {
//     final isSelected = _selectedIndex == index;
//     return Column(
//       mainAxisSize: MainAxisSize.min,
//       children: [
//         Icon(icon, color: isSelected ? Colors.yellow : Colors.white, size: 28),
//         Text(
//           label,
//           style: TextStyle(
//             color: isSelected ? Colors.yellow : Colors.white,
//             fontSize: 12,
//             fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
//           ),
//         ),
//         if (isSelected)
//           Container(
//             margin: EdgeInsets.only(top: 4),
//             width: 8,
//             height: 8,
//             decoration: BoxDecoration(
//               color: Colors.yellow,
//               shape: BoxShape.circle,
//             ),
//           ),
//       ],
//     );
//   }
//
//   Widget _buildCalendarIcon() {
//     return GestureDetector(
//       onTap: () {
//         Navigator.push(
//           context,
//           MaterialPageRoute(builder: (context) => AttendanceCalendar()),
//         );
//       },
//       child: Container(
//         alignment: Alignment.center,
//         height: 100,
//         width: 100,
//         child: Stack(
//           alignment: Alignment.center,
//           children: [
//             Icon(Icons.edit_calendar_outlined, color: Colors.blue, size: 80),
//             Positioned(
//               bottom: 4,
//               right: 10,
//               child: Icon(Icons.access_time, color: Colors.blue, size: 34),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildBusIcon() {
//     return GestureDetector(
//       onTap: () async {
//         final pref = await SharedPreferences.getInstance();
//         String ip = pref.getString("url").toString();
//         String url = ip + "stud_view_map";
//         var data = await http.post(Uri.parse(url), body: {
//           'lid': pref.getString("lid").toString()
//         });
//
//         var jsondata = json.decode(data.body);
//         String status = jsondata['status'];
//
//         var lat = jsondata["latitude"];
//         var lon = jsondata["longitude"];
//
//         Uri googleMapsUrl = Uri.parse('https://www.google.com/maps/search/?api=1&query=$lat,$lon');
//
//         if (await canLaunchUrl(googleMapsUrl)) {
//           await launchUrl(googleMapsUrl, mode: LaunchMode.externalApplication);
//         } else {
//           throw 'Could not launch $googleMapsUrl';
//         }
//       },
//       child: Container(
//         alignment: Alignment.center,
//         height: 100,
//         width: 100,
//         child: Stack(
//           alignment: Alignment.center,
//           children: [
//             Icon(Icons.location_searching_outlined, color: Colors.blue, size: 80),
//             Positioned(
//               bottom: 18,
//               child: Icon(Icons.directions_bus, color: Colors.blue, size: 40),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

//
// import 'package:digipass/payment.dart';
// import 'package:digipass/sendcomplaints.dart';
// import 'package:digipass/sstudsendcomplaint.dart';
// import 'package:digipass/track.dart';
// import 'package:flutter/material.dart';
// import 'package:digipass/view_prof_new.dart';
// import 'package:digipass/viewnotification.dart';
// import 'package:digipass/payment.dart';
// import 'package:url_launcher/url_launcher.dart';
// import 'QR.dart';
// import 'calender.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
// import 'map.dart';
// import 'dart:convert';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
// import 'dart:convert';
//
// class UserHome extends StatefulWidget {
//   const UserHome({super.key});
//
//   @override
//   State<UserHome> createState() => _UserHomeState();
// }
//
// class _UserHomeState extends State<UserHome> {
//   int _selectedIndex = 0;
//   String busRoute = 'BUSROUTE';
//   String qr = 'qr';
//   String name = 'name';
//   String email = 'email';
//   String phone = 'phone';
//   String admissions = 'admissions';
//   String address = 'address';
//   String department = 'department';
//   String batch = 'batch';
//   String image = 'photo';
//
//   @override
//   void initState() {
//     super.initState();
//     fetchData();
//   }
//
//   void _onItemTapped(int index) {
//     setState(() {
//       _selectedIndex = index;
//     });
//
//     switch (index) {
//       case 0:
//         break;
//       case 1:
//         Navigator.push(
//           context,
//           MaterialPageRoute(builder: (context) => stud_complaint()),
//         );
//         break;
//       case 2:
//         Navigator.push(
//           context,
//           MaterialPageRoute(builder: (context) => ViewPaymentApp()),
//         );
//         break;
//       case 3:
//         Navigator.push(
//           context,
//           MaterialPageRoute(builder: (context) => viewnotification()),
//         );
//         break;
//     }
//   }
//
//   void fetchData() async {
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     String url = prefs.getString('url') ?? '';
//     String lid = prefs.getString('lid') ?? '';
//     final responseUrl = Uri.parse("$url/student_view_profile");
//
//     try {
//       final response = await http.post(responseUrl, body: {'lid': lid});
//       if (response.statusCode == 200) {
//         final data = jsonDecode(response.body);
//         if (data['status'] == 'ok') {
//           setState(() {
//             busRoute = data['BUSROUTE'].toString();
//             email = data['email'].toString();
//             name = data['name'].toString();
//             phone = data['phone'].toString();
//             admissions = data['admissions'].toString();
//             address = data['address'].toString();
//             department = data['department'].toString();
//             batch = data['batch'].toString();
//             qr = "${prefs.getString('imgurl2') ?? ''}${data['qr']}";
//             image = "${prefs.getString('imgurl2') ?? ''}${data['photo']}";
//           });
//         } else {
//           Fluttertoast.showToast(msg: 'Not Found');
//         }
//       } else {
//         Fluttertoast.showToast(msg: 'Network Error');
//       }
//     } catch (e) {
//       Fluttertoast.showToast(msg: e.toString());
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: Column(
//         children: [
//           Container(
//             padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
//             decoration: BoxDecoration(
//               color: Colors.blue.shade800,
//               borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
//               boxShadow: [
//                 BoxShadow(
//                   color: Colors.black26,
//                   blurRadius: 8,
//                   offset: Offset(0, 4),
//                 ),
//               ],
//             ),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Text(
//                   "DIGI-PASS",
//                   style: TextStyle(
//                     color: Colors.white,
//                     fontSize: 24,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//                 GestureDetector(
//                   onTap: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(builder: (context) => UserProfile(title: '')),
//                     );
//                   },
//                   child: CircleAvatar(
//                     backgroundImage: NetworkImage(image),
//                     radius: 50,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           Padding(
//             padding: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 16.0),
//             child: Container(
//               width: double.infinity,
//               height: 100,
//               decoration: BoxDecoration(
//                 color: Colors.blueAccent.withOpacity(0.1),
//                 borderRadius: BorderRadius.circular(16),
//                 boxShadow: [
//                   BoxShadow(
//                     color: Colors.black12,
//                     blurRadius: 8,
//                     offset: Offset(0, 4),
//                   ),
//                 ],
//               ),
//               child: Center(
//                 child: Column(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Text(
//                       "Remaining Travel Days",
//                       style: TextStyle(fontSize: 18, color: Colors.blue),
//                     ),
//                     SizedBox(height: 10),
//                     Text(
//                       "5 Days | ₹100",
//                       style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.black),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//           Expanded(
//             child: Padding(
//               padding: const EdgeInsets.all(16),
//               child: Row(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Column(
//                     children: [
//                       _buildCalendarIcon(),
//                       SizedBox(height: 20),
//                       _buildBusIcon(),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//       bottomNavigationBar: _buildBottomNavigationBar(),
//       floatingActionButton: FloatingActionButton(
//         onPressed: () {
//           Navigator.push(context, MaterialPageRoute(builder: (context) => QRPage(title: '')));
//         },
//         child: Icon(Icons.qr_code_scanner, size: 36),
//         backgroundColor: Colors.lightBlue.shade900,
//         elevation:6 ,
//       ),
//       floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
//     );
//   }
//
//   Widget _buildBottomNavigationBar() {
//     return BottomAppBar(
//       shape: CircularNotchedRectangle(),
//       notchMargin: 8,
//       color: Colors.lightBlue.shade900,
//       child: Container(
//         height: 60,
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//           children: [
//             _buildStyledIconButton(Icons.home_outlined, "Home", 0),
//             _buildStyledIconButton(Icons.feedback_outlined, "Complaint", 1),
//             SizedBox(width: 40),
//             _buildStyledIconButton(Icons.payment_outlined, "Payment", 2),
//             _buildStyledIconButton(Icons.notifications_outlined, "Notifications", 3),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildStyledIconButton(IconData icon, String label, int index) {
//     final isSelected = _selectedIndex == index;
//     return InkWell(
//       onTap: () {
//         setState(() {
//           _selectedIndex = index;
//         });
//
//         // Navigation logic based on the selected index
//         switch (index) {
//           case 0:
//           // Home
//             break;
//           case 1:
//             Navigator.push(
//               context,
//               MaterialPageRoute(builder: (context) => stud_complaint()),
//             );
//             break;
//           case 2:
//             Navigator.push(
//               context,
//               MaterialPageRoute(builder: (context) => ViewPaymentApp()),
//             );
//             break;
//           case 3:
//             Navigator.push(
//               context,
//               MaterialPageRoute(builder: (context) => viewnotification()),
//             );
//             break;
//           default:
//             break;
//         }
//       },
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Icon(
//             icon,
//             color: isSelected ? Colors.black : Colors.white,
//             size: 20,
//           ),
//           Text(
//             label,
//             style: TextStyle(
//               color: isSelected ? Colors.black : Colors.white,
//               fontSize: 12,
//               fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
//             ),
//           ),
//           if (isSelected)
//             Container(
//               margin: EdgeInsets.only(top: 4),
//               width: 18,
//               height: 2,
//               decoration: BoxDecoration(
//                 color: Colors.black,
//                 shape: BoxShape.rectangle,
//               ),
//             ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildBusIcon() {
//     return GestureDetector(
//       onTap: () async {
//         final pref = await SharedPreferences.getInstance();
//         String ip = pref.getString("url").toString();
//         String url = ip + "stud_view_map";
//         var data = await http.post(Uri.parse(url), body: {
//           'lid': pref.getString("lid").toString()
//         });
//
//         var jsondata = json.decode(data.body);
//         String status = jsondata['status'];
//
//         var lat = jsondata["latitude"];
//         var lon = jsondata["longitude"];
//
//         Uri googleMapsUrl = Uri.parse('https://www.google.com/maps/search/?api=1&query=$lat,$lon');
//
//         if (await canLaunchUrl(googleMapsUrl)) {
//           await launchUrl(googleMapsUrl, mode: LaunchMode.externalApplication);
//         } else {
//           throw 'Could not launch $googleMapsUrl';
//         }
//       },
//       child: Container(
//         alignment: Alignment.center,
//         height: 100,
//         width: 100,
//         child: Stack(
//           alignment: Alignment.center,
//           children: [
//             Icon(Icons.location_searching_outlined, color: Colors.blue, size: 80),
//             Positioned(
//               bottom: 18,
//               child: Icon(Icons.directions_bus, color: Colors.blue, size: 40),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildCalendarIcon() {
//     return GestureDetector(
//       onTap: () {
//         Navigator.push(
//           context,
//           MaterialPageRoute(builder: (context) => AttendanceCalendar()),
//         );
//       },
//       child: Container(
//         alignment: Alignment.center,
//         height: 100,
//         width: 100,
//         child: Stack(
//           alignment: Alignment.center,
//           children: [
//             Icon(Icons.edit_calendar_outlined, color: Colors.blue, size: 80),
//             Positioned(
//               bottom: 4,
//               right: 10,
//               child: Icon(Icons.access_time, color: Colors.blue, size: 34),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }


// import 'package:digipass/payment.dart';
// import 'package:digipass/sendcomplaints.dart';
// import 'package:digipass/sstudsendcomplaint.dart';
// import 'package:digipass/track.dart';
// import 'package:flutter/material.dart';
// import 'package:digipass/view_prof_new.dart';
// import 'package:digipass/viewnotification.dart';
// import 'package:digipass/payment.dart';
// import 'package:url_launcher/url_launcher.dart';
// import 'QR.dart';
// import 'calender.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
// import 'map.dart';
// import 'dart:convert';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
// import 'dart:convert';
//
// class UserHome extends StatefulWidget {
//   const UserHome({super.key});
//
//   @override
//   State<UserHome> createState() => _UserHomeState();
// }
//
// class _UserHomeState extends State<UserHome> {
//   int _selectedIndex = 0;
//   String busRoute = 'BUSROUTE';
//   String qr = 'qr';
//   String name = 'name';
//   String email = 'email';
//   String phone = 'phone';
//   String admissions = 'admissions';
//   String address = 'address';
//   String department = 'department';
//   String batch = 'batch';
//   String image = 'photo';
//
//   @override
//   void initState() {
//     super.initState();
//     fetchData();
//   }
//
//   void _onItemTapped(int index) {
//     setState(() {
//       _selectedIndex = index;
//     });
//
//     switch (index) {
//       case 0:
//         break;
//       case 1:
//         Navigator.push(
//           context,
//           MaterialPageRoute(builder: (context) => stud_complaint()),
//         );
//         break;
//       case 2:
//         Navigator.push(
//           context,
//           MaterialPageRoute(builder: (context) => ViewPaymentApp()),
//         );
//         break;
//       case 3:
//         Navigator.push(
//           context,
//           MaterialPageRoute(builder: (context) => viewnotification()),
//         );
//         break;
//     }
//   }
//
//   void fetchData() async {
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     String url = prefs.getString('url') ?? '';
//     String lid = prefs.getString('lid') ?? '';
//     final responseUrl = Uri.parse("$url/student_view_profile");
//
//     try {
//       final response = await http.post(responseUrl, body: {'lid': lid});
//       if (response.statusCode == 200) {
//         final data = jsonDecode(response.body);
//         if (data['status'] == 'ok') {
//           setState(() {
//             busRoute = data['BUSROUTE'].toString();
//             email = data['email'].toString();
//             name = data['name'].toString();
//             phone = data['phone'].toString();
//             admissions = data['admissions'].toString();
//             address = data['address'].toString();
//             department = data['department'].toString();
//             batch = data['batch'].toString();
//             qr = "${prefs.getString('imgurl2') ?? ''}${data['qr']}";
//             image = "${prefs.getString('imgurl2') ?? ''}${data['photo']}";
//           });
//         } else {
//           Fluttertoast.showToast(msg: 'Not Found');
//         }
//       } else {
//         Fluttertoast.showToast(msg: 'Network Error');
//       }
//     } catch (e) {
//       Fluttertoast.showToast(msg: e.toString());
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Color(0xFFF0F4F8), // Light grayish blue background
//       body: Column(
//         children: [
//           Container(
//             padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
//             decoration: BoxDecoration(
//               color: Color(0xFF1E3A8A), // Deep blue color for header
//               borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
//               boxShadow: [
//                 BoxShadow(
//                   color: Colors.black26,
//                   blurRadius: 8,
//                   offset: Offset(0, 4),
//                 ),
//               ],
//             ),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Text(
//                   "DIGI-PASS",
//                   style: TextStyle(
//                     color: Colors.white,
//                     fontSize: 24,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//                 GestureDetector(
//                   onTap: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(builder: (context) => UserProfile(title: '')),
//                     );
//                   },
//                   child: CircleAvatar(
//                     backgroundImage: NetworkImage(image),
//                     radius: 50,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           Padding(
//             padding: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 16.0),
//             child: Container(
//               width: double.infinity,
//               height: 100,
//               decoration: BoxDecoration(
//                 color: Color(0xFFBBDEFB).withOpacity(0.1), // Light blue accent container
//                 borderRadius: BorderRadius.circular(16),
//                 boxShadow: [
//                   BoxShadow(
//                     color: Colors.black12,
//                     blurRadius: 8,
//                     offset: Offset(0, 4),
//                   ),
//                 ],
//               ),
//               child: Center(
//                 child: Column(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Text(
//                       "Remaining Travel Days",
//                       style: TextStyle(fontSize: 18, color: Color(0xFF1976D2)), // Blue text
//                     ),
//                     SizedBox(height: 10),
//                     Text(
//                       "5 Days | ₹100",
//                       style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.black),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//           Expanded(
//             child: Padding(
//               padding: const EdgeInsets.all(16),
//               child: Row(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Column(
//                     children: [
//                       _buildCalendarIcon(),
//                       SizedBox(height: 20),
//                       _buildBusIcon(),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//       bottomNavigationBar: _buildBottomNavigationBar(),
//       floatingActionButton: FloatingActionButton(
//         onPressed: () {
//           Navigator.push(context, MaterialPageRoute(builder: (context) => QRPage(title: '')));
//         },
//         child: Icon(Icons.qr_code_scanner, size: 36),
//         backgroundColor: Color(0xFF1976D2), // Blue color for FAB
//         elevation: 6,
//       ),
//       floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
//     );
//   }
//
//   Widget _buildBottomNavigationBar() {
//     return BottomAppBar(
//       shape: CircularNotchedRectangle(),
//       notchMargin: 8,
//       color: Color(0xFF1976D2), // Blue color for BottomAppBar
//       child: Container(
//         height: 60,
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//           children: [
//             _buildStyledIconButton(Icons.home_outlined, "Home", 0),
//             _buildStyledIconButton(Icons.feedback_outlined, "Complaint", 1),
//             SizedBox(width: 40),
//             _buildStyledIconButton(Icons.payment_outlined, "Payment", 2),
//             _buildStyledIconButton(Icons.notifications_outlined, "Notifications", 3),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildStyledIconButton(IconData icon, String label, int index) {
//     final isSelected = _selectedIndex == index;
//     return InkWell(
//       onTap: () {
//         setState(() {
//           _selectedIndex = index;
//         });
//
//         // Navigation logic based on the selected index
//         switch (index) {
//           case 0:
//           // Home
//             break;
//           case 1:
//             Navigator.push(
//               context,
//               MaterialPageRoute(builder: (context) => stud_complaint()),
//             );
//             break;
//           case 2:
//             Navigator.push(
//               context,
//               MaterialPageRoute(builder: (context) => ViewPaymentApp()),
//             );
//             break;
//           case 3:
//             Navigator.push(
//               context,
//               MaterialPageRoute(builder: (context) => viewnotification()),
//             );
//             break;
//           default:
//             break;
//         }
//       },
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Icon(
//             icon_,
//             color: isSelected ? Colors.black : Colors.white,
//             size: 20,
//           ),
//           Text(
//             label,
//             style: TextStyle(
//               color: isSelected ? Colors.black : Colors.white,
//               fontSize: 12,
//               fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
//             ),
//           ),
//           if (isSelected)
//             Container(
//               margin: EdgeInsets.only(top: 4),
//               width: 18,
//               height: 2,
//               decoration: BoxDecoration(
//                 color: Colors.black,
//                 shape: BoxShape.rectangle,
//
//               ),
//             ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildBusIcon() {
//     return GestureDetector(
//       onTap: () async {
//         final pref = await SharedPreferences.getInstance();
//         String ip = pref.getString("url").toString();
//         String url = ip + "stud_view_map";
//         var data = await http.post(Uri.parse(url), body: {
//           'lid': pref.getString("lid").toString()
//         });
//
//         var jsondata = json.decode(data.body);
//         String status = jsondata['status'];
//
//         var lat = jsondata["latitude"];
//         var lon = jsondata["longitude"];
//
//         Uri googleMapsUrl = Uri.parse('https://www.google.com/maps/search/?api=1&query=$lat,$lon');
//
//         if (await canLaunchUrl(googleMapsUrl)) {
//           await launchUrl(googleMapsUrl, mode: LaunchMode.externalApplication);
//         } else {
//           throw 'Could not launch $googleMapsUrl';
//         }
//       },
//       child: Container(
//         alignment: Alignment.center,
//         height: 100,
//         width: 100,
//         child: Stack(
//           alignment: Alignment.center,
//           children: [
//             Icon(Icons.location_searching_outlined, color: Color(0xFF1976D2), size: 80),
//             Positioned(
//               bottom: 18,
//               child: Icon(Icons.directions_bus, color: Color(0xFF1976D2), size: 40),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildCalendarIcon() {
//     return GestureDetector(
//       onTap: () {
//         Navigator.push(
//           context,
//           MaterialPageRoute(builder: (context) => AttendanceCalendar()),
//         );
//       },
//       child: Container(
//         alignment: Alignment.center,
//         height: 100,
//         width: 100,
//         child: Stack(
//           alignment: Alignment.center,
//           children: [
//             Icon(Icons.edit_calendar_outlined, color: Color(0xFF1976D2), size: 80),
//             Positioned(
//               bottom: 4,
//               right: 10,
//               child: Icon(Icons.access_time, color: Color(0xFF1976D2), size: 34),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
//

// import 'package:digipass/payment.dart';
// import 'package:digipass/sendcomplaints.dart';
// import 'package:digipass/sstudsendcomplaint.dart';
// import 'package:digipass/track.dart';
// import 'package:flutter/material.dart';
// import 'package:digipass/view_prof_new.dart';
// import 'package:digipass/viewnotification.dart';
// import 'package:digipass/payment.dart';
// import 'package:url_launcher/url_launcher.dart';
// import 'QR.dart';
// import 'calender.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
// import 'map.dart';
// import 'dart:convert';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
// import 'dart:convert';
//
// class UserHome extends StatefulWidget {
//   const UserHome({super.key});
//
//   @override
//   State<UserHome> createState() => _UserHomeState();
// }
//
// class _UserHomeState extends State<UserHome> {
//   int _selectedIndex = 0;
//   String busRoute = 'BUSROUTE';
//   String qr = 'qr';
//   String name = 'name';
//   String email = 'email';
//   String phone = 'phone';
//   String admissions = 'admissions';
//   String address = 'address';
//   String department = 'department';
//   String batch = 'batch';
//   String image = 'photo';
//   String balance="";
//
//   @override
//   void initState() {
//     super.initState();
//     fetchData();
//     fetchbalance();
//   }
//
//   void _onItemTapped(int index) {
//     setState(() {
//       _selectedIndex = index;
//     });
//
//     switch (index) {
//       case 0:
//         break;
//       case 1:
//         Navigator.push(
//           context,
//           MaterialPageRoute(builder: (context) => stud_complaint()),
//         );
//         break;
//       case 2:
//         Navigator.push(
//           context,
//           MaterialPageRoute(builder: (context) => ViewPaymentApp()),
//         );
//         break;
//       case 3:
//         Navigator.push(
//           context,
//           MaterialPageRoute(builder: (context) => viewnotification()),
//         );
//         break;
//     }
//   }
//
//   void fetchData() async {
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     String url = prefs.getString('url') ?? '';
//     String lid = prefs.getString('lid') ?? '';
//     final responseUrl = Uri.parse("$url/student_view_profile");
//
//     try {
//       final response = await http.post(responseUrl, body: {'lid': lid});
//       if (response.statusCode == 200) {
//         final data = jsonDecode(response.body);
//         if (data['status'] == 'ok') {
//           setState(() {
//             busRoute = data['BUSROUTE'].toString();
//             email = data['email'].toString();
//             name = data['name'].toString();
//             phone = data['phone'].toString();
//             admissions = data['admissions'].toString();
//             address = data['address'].toString();
//             department = data['department'].toString();
//             batch = data['batch'].toString();
//             qr = "${prefs.getString('imgurl2') ?? ''}${data['qr']}";
//             image = "${prefs.getString('imgurl2') ?? ''}${data['photo']}";
//           });
//         } else {
//           Fluttertoast.showToast(msg: 'Not Found');
//         }
//       } else {
//         Fluttertoast.showToast(msg: 'Network Error');
//       }
//     } catch (e) {
//       Fluttertoast.showToast(msg: e.toString());
//     }
//   }
//
//
//
//   void fetchbalance() async {
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     String url = prefs.getString('url') ?? '';
//     String lid = prefs.getString('lid') ?? '';
//     final responseUrl = Uri.parse("$url/displaybalance");
//
//     try {
//       final response = await http.post(responseUrl, body: {'lid': lid});
//       if (response.statusCode == 200) {
//         final data = jsonDecode(response.body);
//         if (data['status'] == 'ok') {
//           setState(() {
//             balance = data['balance'].toString();
//
//           });
//         } else {
//           Fluttertoast.showToast(msg: 'Not Found');
//         }
//       } else {
//         Fluttertoast.showToast(msg: 'Network Error');
//       }
//     } catch (e) {
//       Fluttertoast.showToast(msg: e.toString());
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Color(0xFFF0F4F8), // Light grayish blue background
//       body: Column(
//         children: [
//           Container(
//             padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
//             decoration: BoxDecoration(
//               color: Color(0xFF1E3A8A), // Deep blue color for header
//               borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
//               boxShadow: [
//                 BoxShadow(
//                   color: Colors.black26,
//                   blurRadius: 8,
//                   offset: Offset(0, 4),
//                 ),
//               ],
//             ),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Text(
//                   "DIGI-PASS",
//                   style: TextStyle(
//                     color: Colors.white,
//                     fontSize: 24,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//                 GestureDetector(
//                   onTap: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(builder: (context) => UserProfile(title: '')),
//                     );
//                   },
//                   child: CircleAvatar(
//                     backgroundImage: NetworkImage(image),
//                     radius: 50,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           Padding(
//             padding: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 16.0),
//             child: Container(
//               width: double.infinity,
//               height: 100,
//               decoration: BoxDecoration(
//                 color: Color(0xFFBBDEFB).withOpacity(0.1), // Light blue accent container
//                 borderRadius: BorderRadius.circular(16),
//                 boxShadow: [
//                   BoxShadow(
//                     color: Colors.black26,
//                     blurRadius: 8,
//                     offset: Offset(0, 4),
//                   ),
//                 ],
//               ),
//               child: Center(
//                 child: Column(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Text(
//                       "Remaining Travel Days",
//                       style: TextStyle(fontSize: 18, color: Color(0xFF1976D2)), // Blue text
//                     ),
//                     SizedBox(height: 10),
//                     Text(
//                      "  Trips      :                "   +balance+" " "\n" "  Amount :            ₹ 100",
//                       style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.black),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//           Expanded(
//             child: Padding(
//               padding: const EdgeInsets.all(16),
//               child: Row(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Column(
//                     children: [
//                       _buildCalendarIcon(),
//                       SizedBox(height: 20),
//                       _buildBusIcon(),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//       bottomNavigationBar: _buildBottomNavigationBar(),
//       floatingActionButton: FloatingActionButton(
//         onPressed: () {
//           Navigator.push(context, MaterialPageRoute(builder: (context) => QRPage(title: '')));
//         },
//         child: Icon(Icons.qr_code_scanner, size: 36),
//         backgroundColor: Color(0xFF1976D2), // Blue color for FAB
//         elevation: 6,
//       ),
//       floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
//     );
//   }
//
//   Widget _buildBottomNavigationBar() {
//     return BottomAppBar(
//       shape: CircularNotchedRectangle(),
//       notchMargin: 8,
//       color: Color(0xFF1976D2), // Blue color for BottomAppBar
//       child: Container(
//         height: 60,
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//           children: [
//             _buildStyledIconButton(Icons.home_outlined, "Home", 0),
//             _buildStyledIconButton(Icons.feedback_outlined, "Complaint", 1),
//             SizedBox(width: 40),
//             _buildStyledIconButton(Icons.payment_outlined, "Payment", 2),
//             _buildStyledIconButton(Icons.notifications_outlined, "Notifications", 3),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildStyledIconButton(IconData icon, String label, int index) {
//     final isSelected = _selectedIndex == index;
//     return InkWell(
//       onTap: () {
//         setState(() {
//           _selectedIndex = index;
//         });
//
//         // Navigation logic based on the selected index
//         switch (index) {
//           case 0:
//           // Home
//             break;
//           case 1:
//             Navigator.push(
//               context,
//               MaterialPageRoute(builder: (context) => stud_complaint()),
//             );
//             break;
//           case 2:
//             Navigator.push(
//               context,
//               MaterialPageRoute(builder: (context) => ViewPaymentApp()),
//             );
//             break;
//           case 3:
//             Navigator.push(
//               context,
//               MaterialPageRoute(builder: (context) => viewnotification()),
//             );
//             break;
//           default:
//             break;
//         }
//       },
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Icon(
//             isSelected ? _getFilledIcon(icon) : icon, // Switch between outlined and filled icons
//             color: isSelected ? Colors.black : Colors.white,
//             size: 20,
//           ),
//           Text(
//             label,
//             style: TextStyle(
//               color: isSelected ? Colors.black : Colors.white,
//               fontSize: 12,
//               fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
//             ),
//           ),
//           if (isSelected)
//             Container(
//               margin: EdgeInsets.only(top: 4),
//               width: 18,
//               height: 2,
//               decoration: BoxDecoration(
//                 color: Colors.black,
//                 shape: BoxShape.rectangle,
//               ),
//             ),
//         ],
//       ),
//     );
//   }
//
//   IconData _getFilledIcon(IconData outlinedIcon) {
//     switch (outlinedIcon) {
//       case Icons.home_outlined:
//         return Icons.home;
//       case Icons.feedback_outlined:
//         return Icons.feedback;
//       case Icons.payment_outlined:
//         return Icons.payment;
//       case Icons.notifications_outlined:
//         return Icons.notifications;
//       default:
//         return outlinedIcon; // Return the same icon if no match is found
//     }
//   }
//
//   Widget _buildBusIcon() {
//     return GestureDetector(
//       onTap: () async {
//         final pref = await SharedPreferences.getInstance();
//         String ip = pref.getString("url").toString();
//         String url = ip + "stud_view_map";
//         var data = await http.post(Uri.parse(url), body: {
//           'lid': pref.getString("lid").toString()
//         });
//
//         var jsondata = json.decode(data.body);
//         String status = jsondata['status'];
//
//         var lat = jsondata["latitude"];
//         var lon = jsondata["longitude"];
//
//         Uri googleMapsUrl = Uri.parse('https://www.google.com/maps/search/?api=1&query=$lat,$lon');
//
//         if (await canLaunchUrl(googleMapsUrl)) {
//           await launchUrl(googleMapsUrl, mode: LaunchMode.externalApplication);
//         } else {
//           throw 'Could not launch $googleMapsUrl';
//         }
//       },
//       child: Container(
//         alignment: Alignment.center,
//         height: 100,
//         width: 100,
//         child: Stack(
//           alignment: Alignment.center,
//           children: [
//             Icon(Icons.location_searching_outlined, color: Color(0xFF1976D2), size: 80),
//             Positioned(
//               bottom: 18,
//               child: Icon(Icons.directions_bus, color: Color(0xFF1976D2), size: 40),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildCalendarIcon() {
//     return GestureDetector(
//       onTap: () {
//         Navigator.push(
//           context,
//           MaterialPageRoute(builder: (context) => AttendanceCalendar()),
//         );
//       },
//       child: Container(
//         alignment: Alignment.center,
//         height: 100,
//         width: 100,
//         child: Stack(
//           alignment: Alignment.center,
//           children: [
//             Icon(Icons.edit_calendar_outlined, color: Color(0xFF1976D2), size: 80),
//             Positioned(
//               bottom: 4,
//               right: 10,
//               child: Icon(Icons.access_time, color: Color(0xFF1976D2), size: 34),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
//



// import 'package:digipass/payment.dart';
// import 'package:digipass/sendcomplaints.dart';
// import 'package:digipass/sstudsendcomplaint.dart';
// import 'package:digipass/track.dart';
// import 'package:flutter/material.dart';
// import 'package:digipass/view_prof_new.dart';
// import 'package:digipass/viewnotification.dart';
// import 'package:url_launcher/url_launcher.dart';
// import 'QR.dart';
// import 'calender.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
// import 'dart:convert';
// import 'package:fluttertoast/fluttertoast.dart';
//
// class UserHome extends StatefulWidget {
//   const UserHome({super.key});
//
//   @override
//   State<UserHome> createState() => _UserHomeState();
// }
//
// class _UserHomeState extends State<UserHome> {
//   int _selectedIndex = 0;
//   String busRoute = 'BUSROUTE';
//   String qr = 'qr';
//   String name = 'name';
//   String email = 'email';
//   String phone = 'phone';
//   String admissions = 'admissions';
//   String address = 'address';
//   String department = 'department';
//   String batch = 'batch';
//   String image = 'photo';
//   String balance = "";
//   String trips = "10";
//
//   @override
//   void initState() {
//     super.initState();
//     fetchData();
//     fetchbalance();
//   }
//
//   void _onItemTapped(int index) {
//     setState(() {
//       _selectedIndex = index;
//     });
//
//     switch (index) {
//       case 0:
//         break;
//       case 1:
//         Navigator.push(
//           context,
//           MaterialPageRoute(builder: (context) => stud_complaint()),
//         );
//         break;
//       case 2:
//         Navigator.push(
//           context,
//           MaterialPageRoute(builder: (context) => ViewPaymentApp()),
//         );
//         break;
//       case 3:
//         Navigator.push(
//           context,
//           MaterialPageRoute(builder: (context) => viewnotification()),
//         );
//         break;
//     }
//   }
//
//   void fetchData() async {
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     String url = prefs.getString('url') ?? '';
//     String lid = prefs.getString('lid') ?? '';
//     final responseUrl = Uri.parse("$url/student_view_profile");
//
//     try {
//       final response = await http.post(responseUrl, body: {'lid': lid});
//       if (response.statusCode == 200) {
//         final data = jsonDecode(response.body);
//         if (data['status'] == 'ok') {
//           setState(() {
//             busRoute = data['BUSROUTE'].toString();
//             email = data['email'].toString();
//             name = data['name'].toString();
//             phone = data['phone'].toString();
//             admissions = data['admissions'].toString();
//             address = data['address'].toString();
//             department = data['department'].toString();
//             batch = data['batch'].toString();
//             qr = "${prefs.getString('imgurl2') ?? ''}${data['qr']}";
//             image = "${prefs.getString('imgurl2') ?? ''}${data['photo']}";
//           });
//         } else {
//           Fluttertoast.showToast(msg: 'Not Found');
//         }
//       } else {
//         Fluttertoast.showToast(msg: 'Network Error');
//       }
//     } catch (e) {
//       Fluttertoast.showToast(msg: e.toString());
//     }
//   }
//
//   void fetchbalance() async {
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     String url = prefs.getString('url') ?? '';
//     String lid = prefs.getString('lid') ?? '';
//     final responseUrl = Uri.parse("$url/displaybalance");
//
//     try {
//       final response = await http.post(responseUrl, body: {'lid': lid});
//       if (response.statusCode == 200) {
//         final data = jsonDecode(response.body);
//         if (data['status'] == 'ok') {
//           setState(() {
//             balance = data['balance'].toString();
//             trips = data['trips'].toString(); // Assuming trips count comes from API
//           });
//         } else {
//           Fluttertoast.showToast(msg: 'Not Found');
//         }
//       } else {
//         Fluttertoast.showToast(msg: 'Network Error');
//       }
//     } catch (e) {
//       Fluttertoast.showToast(msg: e.toString());
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Color(0xFFF0F4F8), // Light grayish blue background
//       body: Column(
//         children: [
//           Container(
//             padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
//             decoration: BoxDecoration(
//               color: Color(0xFF1E3A8A), // Deep blue color for header
//               borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
//               boxShadow: [
//                 BoxShadow(
//                   color: Colors.black26,
//                   blurRadius: 8,
//                   offset: Offset(0, 4),
//                 ),
//               ],
//             ),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Text(
//                   "DIGI-PASS",
//                   style: TextStyle(
//                     color: Colors.white,
//                     fontSize: 24,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//                 GestureDetector(
//                   onTap: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(builder: (context) => UserProfile(title: '')),
//                     );
//                   },
//                   child: CircleAvatar(
//                     backgroundImage: NetworkImage(image),
//                     radius: 50,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           Padding(
//             padding: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 16.0),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 _buildInfoCard("Trips", "$balance", Icons.directions_bus_outlined),
//                 _buildInfoCard("Amount", trips, Icons.account_balance_wallet_outlined),
//               ],
//             ),
//           ),
//           Expanded(
//             child: Padding(
//               padding: const EdgeInsets.all(16),
//               child: Row(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Column(
//                     children: [
//                       _buildCalendarIcon(),
//                       SizedBox(height: 20),
//                       _buildBusIcon(),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//       bottomNavigationBar: _buildBottomNavigationBar(),
//       floatingActionButton: FloatingActionButton(
//         onPressed: () {
//           Navigator.push(context, MaterialPageRoute(builder: (context) => QRPage(title: '')));
//         },
//         child: Icon(Icons.qr_code_scanner, size: 36),
//         backgroundColor: Color(0xFF1976D2), // Blue color for FAB
//         elevation: 6,
//       ),
//       floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
//     );
//   }
//
//   Widget _buildInfoCard(String title, String value, IconData icon) {
//     return Expanded(
//       child: Container(
//         margin: const EdgeInsets.symmetric(horizontal: 8),
//         padding: const EdgeInsets.all(16),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(16),
//           boxShadow: [
//             BoxShadow(
//               color: Colors.black26,
//               blurRadius: 8,
//               offset: Offset(0, 4),
//             ),
//           ],
//         ),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Icon(icon, size: 40, color: Color(0xFF1976D2)),
//             SizedBox(height: 10),
//             Text(
//               title,
//               style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: Colors.black54),
//             ),
//             SizedBox(height: 8),
//             Text(
//               value,
//               style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.black),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildBottomNavigationBar() {
//     return BottomAppBar(
//       shape: CircularNotchedRectangle(),
//       notchMargin: 8,
//       color: Color(0xFF1976D2), // Blue color for BottomAppBar
//       child: Container(
//         height: 60,
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//           children: [
//             _buildStyledIconButton(Icons.home_outlined, "Home", 0),
//             _buildStyledIconButton(Icons.feedback_outlined, "Complaint", 1),
//             SizedBox(width: 40),
//             _buildStyledIconButton(Icons.payment_outlined, "Payment", 2),
//             _buildStyledIconButton(Icons.notifications_outlined, "Notifications", 3),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildStyledIconButton(IconData icon, String label, int index) {
//     final isSelected = _selectedIndex == index;
//     return InkWell(
//       onTap: () => _onItemTapped(index),
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Icon(
//             isSelected ? _getFilledIcon(icon) : icon, // Switch between outlined and filled icons
//             color: isSelected ? Colors.black : Colors.white,
//             size: 20,
//           ),
//           Text(
//             label,
//             style: TextStyle(
//               color: isSelected ? Colors.black : Colors.white,
//               fontSize: 12,
//               fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
//             ),
//           ),
//           if (isSelected)
//             Container(
//               margin: EdgeInsets.only(top: 4),
//               width: 18,
//               height: 2,
//               decoration: BoxDecoration(
//                 color: Colors.black,
//                 shape: BoxShape.rectangle,
//               ),
//             ),
//         ],
//       ),
//     );
//   }
//
//   IconData _getFilledIcon(IconData outlinedIcon) {
//     switch (outlinedIcon) {
//       case Icons.home_outlined:
//         return Icons.home;
//       case Icons.feedback_outlined:
//         return Icons.feedback;
//       case Icons.payment_outlined:
//         return Icons.payment;
//       case Icons.notifications_outlined:
//         return Icons.notifications;
//       default:
//         return outlinedIcon; // Return the same icon if no match is found
//     }
//   }
//
//   Widget _buildBusIcon() {
//     return GestureDetector(
//       onTap: () async {
//         final pref = await SharedPreferences.getInstance();
//         String ip = pref.getString("url").toString();
//         String url = ip + "stud_view_map";
//         var data = await http.post(Uri.parse(url), body: {
//           'lid': pref.getString("lid").toString()
//         });
//
//         var jsondata = json.decode(data.body);
//         String status = jsondata['status'];
//
//         var lat = jsondata["latitude"];
//         var lon = jsondata["longitude"];
//
//         Uri googleMapsUrl = Uri.parse('https://www.google.com/maps/search/?api=1&query=$lat,$lon');
//
//         if (await canLaunchUrl(googleMapsUrl)) {
//           await launchUrl(googleMapsUrl, mode: LaunchMode.externalApplication);
//         } else {
//           throw 'Could not launch $googleMapsUrl';
//         }
//       },
//       child: Container(
//         alignment: Alignment.center,
//         height: 100,
//         width: 100,
//         child: Stack(
//           alignment: Alignment.center,
//           children: [
//             Icon(Icons.location_searching_outlined, color: Color(0xFF1976D2), size: 80),
//             Positioned(
//               bottom: 18,
//               child: Icon(Icons.directions_bus, color: Color(0xFF1976D2), size: 40),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildCalendarIcon() {
//     return GestureDetector(
//       onTap: () {
//         Navigator.push(
//           context,
//           MaterialPageRoute(builder: (context) => AttendanceCalendar()),
//         );
//       },
//       child: Container(
//         alignment: Alignment.center,
//         height: 100,
//         width: 100,
//         child: Stack(
//           alignment: Alignment.center,
//           children: [
//             Icon(Icons.edit_calendar_outlined, color: Color(0xFF1976D2), size: 80),
//             Positioned(
//               bottom: 4,
//               right: 10,
//               child: Icon(Icons.access_time, color: Color(0xFF1976D2), size: 34),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:digipass/payment.dart';
import 'package:digipass/sendcomplaints.dart';
import 'package:digipass/sstudsendcomplaint.dart';
import 'package:digipass/track.dart';
import 'package:flutter/material.dart';
import 'package:digipass/view_prof_new.dart';
import 'package:digipass/viewnotification.dart';
import 'package:url_launcher/url_launcher.dart';
import 'QR.dart';
import 'calender.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:fluttertoast/fluttertoast.dart';

class UserHome extends StatefulWidget {
  const UserHome({super.key});

  @override
  State<UserHome> createState() => _UserHomeState();
}

class _UserHomeState extends State<UserHome> {
  int _selectedIndex = 0;
  String busRoute = 'BUSROUTE';
  String qr = 'qr';
  String name = 'name';
  String email = 'email';
  String phone = 'phone';
  String admissions = 'admissions';
  String address = 'address';
  String department = 'department';
  String batch = 'batch';
  String image = 'photo';
  String balance = "";
  String trips = "10";

  @override
  void initState() {
    super.initState();
    fetchData();
    fetchbalance();
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });

    switch (index) {
      case 0:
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

  void fetchData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String url = prefs.getString('url') ?? '';
    String lid = prefs.getString('lid') ?? '';
    final responseUrl = Uri.parse("$url/student_view_profile");

    try {
      final response = await http.post(responseUrl, body: {'lid': lid});
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data['status'] == 'ok') {
          setState(() {
            busRoute = data['BUSROUTE'].toString();
            email = data['email'].toString();
            name = data['name'].toString();
            phone = data['phone'].toString();
            admissions = data['admissions'].toString();
            address = data['address'].toString();
            department = data['department'].toString();
            batch = data['batch'].toString();
            qr = "${prefs.getString('imgurl2') ?? ''}${data['qr']}";
            image = "${prefs.getString('imgurl2') ?? ''}${data['photo']}";
          });
        } else {
          Fluttertoast.showToast(msg: 'Not Found');
        }
      } else {
        Fluttertoast.showToast(msg: 'Network Error');
      }
    } catch (e) {
      Fluttertoast.showToast(msg: e.toString());
    }
  }

  void fetchbalance() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String url = prefs.getString('url') ?? '';
    String lid = prefs.getString('lid') ?? '';
    final responseUrl = Uri.parse("$url/displaybalance");

    try {
      final response = await http.post(responseUrl, body: {'lid': lid});
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data['status'] == 'ok') {
          setState(() {
            balance = data['balance'].toString();
            trips = data['trips'].toString();
          });
        } else {
          Fluttertoast.showToast(msg: 'Not Found');
        }
      } else {
        Fluttertoast.showToast(msg: 'Network Error');
      }
    } catch (e) {
      Fluttertoast.showToast(msg: e.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDF6E3),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
            decoration: BoxDecoration(
              color:const Color(0xFF2E4057),
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 8,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "DIGI-PASS",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => UserProfile(title: '')),
                    );
                  },
                  child: CircleAvatar(
                    backgroundImage: NetworkImage(image),
                    radius: 40,
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildInfoCard("          Trips           ", "$balance", Icons.directions_bus_filled_outlined),
                _buildInfoCard("        Amount        ", trips, Icons.account_balance_wallet_outlined),
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Column(
                    children: [
                      _buildCalendarIcon(),
                      SizedBox(height: 20),
                      _buildBusIcon(),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: _buildBottomNavigationBar(),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(context, MaterialPageRoute(builder: (context) => QRPage(title: '')));
        },
        child: Icon(Icons.qr_code_scanner, size: 36),
        backgroundColor: const Color(0xFFC27D2D),
        elevation: 6,
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }

  Widget _buildInfoCard(String title, String value, IconData icon) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFFB29472).withOpacity(0.4), // Golden shadow
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(icon, size: 40, color:const Color(0xFFC27D2D)),
                  SizedBox(height: 10),
                  Text(
                    value,
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color:const Color(0xFFC27D2D),
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(16),
                  bottomRight: Radius.circular(16),
                ),
              ),
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomNavigationBar() {
    return BottomAppBar(
      shape: CircularNotchedRectangle(),
      notchMargin: 8,
      color: const Color(0xFF2E4057),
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
            color: isSelected ? const Color(0xFFC27D2D) : Colors.white,
            size: 20,
          ),
          Text(
            label,
            style: TextStyle(
              color: isSelected ? const Color(0xFFC27D2D) : Colors.white,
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

  Widget _buildBusIcon() {
    return GestureDetector(
      onTap: () async {
        final pref = await SharedPreferences.getInstance();
        String ip = pref.getString("url").toString();
        String url = ip + "stud_view_map";
        var data = await http.post(Uri.parse(url), body: {
          'lid': pref.getString("lid").toString()
        });

        var jsondata = json.decode(data.body);
        String status = jsondata['status'];

        var lat = jsondata["latitude"];
        var lon = jsondata["longitude"];

        Uri googleMapsUrl = Uri.parse('https://www.google.com/maps/search/?api=1&query=$lat,$lon');

        if (await canLaunchUrl(googleMapsUrl)) {
          await launchUrl(googleMapsUrl, mode: LaunchMode.externalApplication);
        } else {
          throw 'Could not launch $googleMapsUrl';
        }
      },
      child: Container(
        alignment: Alignment.center,
        height: 100,
        width: 100,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Icon(Icons.location_searching_outlined, color: const Color(0xFFC27D2D), size: 80),
            Positioned(
              bottom: 18,
              child: Icon(Icons.directions_bus, color: const Color(0xFFC27D2D), size: 40),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCalendarIcon() {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => AttendanceCalendar()),
        );
      },
      child: Container(
        alignment: Alignment.center,
        height: 100,
        width: 100,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Icon(Icons.edit_calendar_outlined,color:const Color(0xFFC27D2D), size: 80),
            Positioned(
                bottom: 4,
                right: 10,
              child: Icon(Icons.access_time, color: const Color(0xFFC27D2D), size: 34),
            ),
          ],
        ),
      ),
    );
  }
}

//
// import 'package:flutter/material.dart';
// import 'package:url_launcher/url_launcher.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
// import 'dart:convert';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'QR.dart';
// import 'calender.dart';
// import 'payment.dart';
// import 'sendcomplaints.dart';
// import 'sstudsendcomplaint.dart';
// import 'track.dart';
// import 'view_prof_new.dart';
// import 'viewnotification.dart';
//
// class UserHome extends StatefulWidget {
//   const UserHome({super.key});
//
//   @override
//   State<UserHome> createState() => _UserHomeState();
// }
//
// class _UserHomeState extends State<UserHome> {
//   int _selectedIndex = 0;
//   String busRoute = 'BUSROUTE';
//   String qr = 'qr';
//   String name = 'name';
//   String email = 'email';
//   String phone = 'phone';
//   String admissions = 'admissions';
//   String address = 'address';
//   String department = 'department';
//   String batch = 'batch';
//   String image = 'photo';
//   String balance = "";
//   String trips = "10";
//
//   @override
//   void initState() {
//     super.initState();
//     fetchData();
//     fetchbalance();
//   }
//
//   void _onItemTapped(int index) {
//     setState(() {
//       _selectedIndex = index;
//     });
//
//     switch (index) {
//       case 0:
//         break;
//       case 1:
//         Navigator.push(
//           context,
//           MaterialPageRoute(builder: (context) => stud_complaint()),
//         );
//         break;
//       case 2:
//         Navigator.push(
//           context,
//           MaterialPageRoute(builder: (context) => ViewPaymentApp()),
//         );
//         break;
//       case 3:
//         Navigator.push(
//           context,
//           MaterialPageRoute(builder: (context) => viewnotification()),
//         );
//         break;
//     }
//   }
//
//   void fetchData() async {
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     String url = prefs.getString('url') ?? '';
//     String lid = prefs.getString('lid') ?? '';
//     final responseUrl = Uri.parse("$url/student_view_profile");
//
//     try {
//       final response = await http.post(responseUrl, body: {'lid': lid});
//       if (response.statusCode == 200) {
//         final data = jsonDecode(response.body);
//         if (data['status'] == 'ok') {
//           setState(() {
//             busRoute = data['BUSROUTE'].toString();
//             email = data['email'].toString();
//             name = data['name'].toString();
//             phone = data['phone'].toString();
//             admissions = data['admissions'].toString();
//             address = data['address'].toString();
//             department = data['department'].toString();
//             batch = data['batch'].toString();
//             qr = "${prefs.getString('imgurl2') ?? ''}${data['qr']}";
//             image = "${prefs.getString('imgurl2') ?? ''}${data['photo']}";
//           });
//         } else {
//           Fluttertoast.showToast(msg: 'Not Found');
//         }
//       } else {
//         Fluttertoast.showToast(msg: 'Network Error');
//       }
//     } catch (e) {
//       Fluttertoast.showToast(msg: e.toString());
//     }
//   }
//
//   void fetchbalance() async {
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     String url = prefs.getString('url') ?? '';
//     String lid = prefs.getString('lid') ?? '';
//     final responseUrl = Uri.parse("$url/displaybalance");
//
//     try {
//       final response = await http.post(responseUrl, body: {'lid': lid});
//       if (response.statusCode == 200) {
//         final data = jsonDecode(response.body);
//         if (data['status'] == 'ok') {
//           setState(() {
//             balance = data['balance'].toString();
//             trips = data['trips'].toString();
//           });
//         } else {
//           Fluttertoast.showToast(msg: 'Not Found');
//         }
//       } else {
//         Fluttertoast.showToast(msg: 'Network Error');
//       }
//     } catch (e) {
//       Fluttertoast.showToast(msg: e.toString());
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFFDF6E3), // Soft beige background
//       body: Column(
//         children: [
//           _buildHeader(),
//           Padding(
//             padding: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 16.0),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 _buildInfoCard("                 Trips                   ", balance, Icons.directions_bus_filled_outlined),
//                 _buildInfoCard("              Balance             ",trips, Icons.account_balance_wallet_outlined),
//               ],
//             ),
//           ),
//           Expanded(
//             child: Padding(
//               padding: const EdgeInsets.all(16),
//               child: Row(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Column(
//                     children: [
//                       _buildCalendarIcon(),
//                       const SizedBox(height: 20),
//                       _buildBusIcon(),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//       bottomNavigationBar: _buildBottomNavigationBar(),
//       floatingActionButton: FloatingActionButton(
//         onPressed: () {
//           Navigator.push(context, MaterialPageRoute(builder: (context) => QRPage(title: '')));
//         },
//         child: const Icon(Icons.qr_code_scanner, size: 36),
//         backgroundColor: const Color(0xFFC27D2D),
//         elevation: 6,
//       ),
//       floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
//     );
//   }
//
//   Widget _buildHeader() {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
//       decoration: BoxDecoration(
//         color: const Color(0xFF2E4057), // Elegant dark blue
//         borderRadius: const BorderRadius.vertical(bottom: Radius.circular(24)),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.2),
//             blurRadius: 8,
//             offset: const Offset(0, 4),
//           ),
//         ],
//       ),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           const Text(
//             "DIGI-PASS",
//             style: TextStyle(
//               color: Colors.white,
//               fontSize: 24,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//           GestureDetector(
//             onTap: () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(builder: (context) => UserProfile(title: '')),
//               );
//             },
//             child: CircleAvatar(
//               backgroundImage: NetworkImage(image),
//               radius: 24,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildInfoCard(String title, String value, IconData icon) {
//     return Expanded(
//       child: Container(
//         margin: const EdgeInsets.symmetric(horizontal: 8),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(16),
//           boxShadow: [
//             BoxShadow(
//               color: const Color(0xFFB29472).withOpacity(0.4), // Golden shadow
//               blurRadius: 12,
//               offset: const Offset(0, 6),
//             ),
//           ],
//         ),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Icon(icon, size: 40, color: const Color(0xFFC27D2D)),
//             const SizedBox(height: 10),
//             Text(
//               value,
//               style: const TextStyle(
//                 fontSize: 22,
//                 fontWeight: FontWeight.bold,
//                 color: Colors.black,
//               ),
//             ),
//             const SizedBox(height: 12),
//             Container(
//               padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
//               decoration: BoxDecoration(
//                 color: const Color(0xFFC27D2D),
//                 borderRadius: BorderRadius.circular(12),
//               ),
//               child: Text(
//                 title,
//                 style: const TextStyle(
//                   fontSize: 14,
//                   color: Colors.white,
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildBottomNavigationBar() {
//     return BottomAppBar(
//       shape: const CircularNotchedRectangle(),
//       notchMargin: 8,
//       color: const Color(0xFF2E4057),
//       child: Container(
//         height: 60,
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//           children: [
//             _buildStyledIconButton(Icons.home_outlined, "Home", 0),
//             _buildStyledIconButton(Icons.feedback_outlined, "Complaint", 1),
//             const SizedBox(width: 40),
//             _buildStyledIconButton(Icons.payment_outlined, "Payment", 2),
//             _buildStyledIconButton(Icons.notifications_outlined, "Notifications", 3),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildStyledIconButton(IconData icon, String label, int index) {
//     final isSelected = _selectedIndex == index;
//     return InkWell(
//       onTap: () => _onItemTapped(index),
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Icon(
//             isSelected ? _getFilledIcon(icon) : icon,
//             color: isSelected ? const Color(0xFFC27D2D) : Colors.white,
//             size: 24,
//           ),
//           const SizedBox(height: 4),
//           Text(
//             label,
//             style: TextStyle(
//               color: isSelected ? const Color(0xFFC27D2D) : Colors.white,
//               fontSize: 12,
//               fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
//             ),
//           ),
//           if (isSelected)
//             Container(
//               margin: const EdgeInsets.only(top: 4),
//               width: 18,
//               height: 2,
//               decoration: const BoxDecoration(
//                 color: Color(0xFFC27D2D),
//               ),
//             ),
//         ],
//       ),
//     );
//   }
//
//   IconData _getFilledIcon(IconData outlinedIcon) {
//     switch (outlinedIcon) {
//       case Icons.home_outlined:
//         return Icons.home;
//       case Icons.feedback_outlined:
//         return Icons.feedback;
//       case Icons.payment_outlined:
//         return Icons.payment;
//       case Icons.notifications_outlined:
//         return Icons.notifications;
//       default:
//         return outlinedIcon;
//     }
//   }
//
//   Widget _buildBusIcon() {
//     return GestureDetector(
//       onTap: () async {
//         SharedPreferences prefs = await SharedPreferences.getInstance();
//         String ip = prefs.getString("url") ?? '';
//         final response = await http.post(Uri.parse("$ip/stud_view_map"), body: {
//           'lid': prefs.getString("lid") ?? '',
//         });
//
//         final data = jsonDecode(response.body);
//         if (data['status'] == 'ok') {
//           final lat = data['latitude'];
//           final lon = data['longitude'];
//           final googleMapsUrl =
//           Uri.parse('https://www.google.com/maps/search/?api=1&query=$lat,$lon');
//
//           if (await canLaunchUrl(googleMapsUrl)) {
//             await launchUrl(googleMapsUrl, mode: LaunchMode.externalApplication);
//           } else {
//             throw 'Could not launch $googleMapsUrl';
//           }
//         } else {
//           Fluttertoast.showToast(msg: 'Location not found');
//         }
//       },
//       child: Container(
//         alignment: Alignment.center,
//         height: 100,
//         width: 100,
//         child: Stack(
//           alignment: Alignment.center,
//           children: [
//             Icon(Icons.location_searching_outlined, color: const Color(0xFFC27D2D), size: 80),
//             const Positioned(
//               bottom: 18,
//               child: Icon(Icons.directions_bus, color: Color(0xFFC27D2D), size: 40),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildCalendarIcon() {
//     return GestureDetector(
//       onTap: () {
//         Navigator.push(
//           context,
//           MaterialPageRoute(builder: (context) => AttendanceCalendar()),
//         );
//       },
//       child: Container(
//         alignment: Alignment.center,
//         height: 100,
//         width: 100,
//         child: Stack(
//           alignment: Alignment.center,
//           children: [
//             Icon(Icons.edit_calendar_outlined, color: const Color(0xFFC27D2D), size: 80),
//             const Positioned(
//               bottom: 4,
//               right: 10,
//               child: Icon(Icons.access_time, color: Color(0xFFC27D2D), size: 34),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
// import 'package:digipass/payment.dart';
// import 'package:digipass/sendcomplaints.dart';
// import 'package:digipass/sstudsendcomplaint.dart';
// import 'package:digipass/track.dart';
// import 'package:flutter/material.dart';
// import 'package:digipass/view_prof_new.dart';
// import 'package:digipass/viewnotification.dart';
// import 'package:url_launcher/url_launcher.dart';
// import 'QR.dart';
// import 'calender.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
// import 'dart:convert';
// import 'package:fluttertoast/fluttertoast.dart';
//
// class UserHome extends StatefulWidget {
//   const UserHome({super.key});
//
//   @override
//   State<UserHome> createState() => _UserHomeState();
// }
//
// class _UserHomeState extends State<UserHome> {
//   int _selectedIndex = 0;
//   String busRoute = 'BUSROUTE';
//   String qr = 'qr';
//   String name = 'name';
//   String email = 'email';
//   String phone = 'phone';
//   String admissions = 'admissions';
//   String address = 'address';
//   String department = 'department';
//   String batch = 'batch';
//   String image = 'photo';
//   String balance = "";
//   String trips = "10";
//
//   @override
//   void initState() {
//     super.initState();
//     fetchData();
//     fetchbalance();
//   }
//
//   void _onItemTapped(int index) {
//     setState(() {
//       _selectedIndex = index;
//     });
//
//     switch (index) {
//       case 0:
//         break;
//       case 1:
//         Navigator.push(
//           context,
//           MaterialPageRoute(builder: (context) => stud_complaint()),
//         );
//         break;
//       case 2:
//         Navigator.push(
//           context,
//           MaterialPageRoute(builder: (context) => ViewPaymentApp()),
//         );
//         break;
//       case 3:
//         Navigator.push(
//           context,
//           MaterialPageRoute(builder: (context) => viewnotification()),
//         );
//         break;
//     }
//   }
//
//   void fetchData() async {
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     String url = prefs.getString('url') ?? '';
//     String lid = prefs.getString('lid') ?? '';
//     final responseUrl = Uri.parse("$url/student_view_profile");
//
//     try {
//       final response = await http.post(responseUrl, body: {'lid': lid});
//       if (response.statusCode == 200) {
//         final data = jsonDecode(response.body);
//         if (data['status'] == 'ok') {
//           setState(() {
//             busRoute = data['BUSROUTE'].toString();
//             email = data['email'].toString();
//             name = data['name'].toString();
//             phone = data['phone'].toString();
//             admissions = data['admissions'].toString();
//             address = data['address'].toString();
//             department = data['department'].toString();
//             batch = data['batch'].toString();
//             qr = "${prefs.getString('imgurl2') ?? ''}${data['qr']}";
//             image = "${prefs.getString('imgurl2') ?? ''}${data['photo']}";
//           });
//         } else {
//           Fluttertoast.showToast(msg: 'Not Found');
//         }
//       } else {
//         Fluttertoast.showToast(msg: 'Network Error');
//       }
//     } catch (e) {
//       Fluttertoast.showToast(msg: e.toString());
//     }
//   }
//
//   void fetchbalance() async {
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     String url = prefs.getString('url') ?? '';
//     String lid = prefs.getString('lid') ?? '';
//     final responseUrl = Uri.parse("$url/displaybalance");
//
//     try {
//       final response = await http.post(responseUrl, body: {'lid': lid});
//       if (response.statusCode == 200) {
//         final data = jsonDecode(response.body);
//         if (data['status'] == 'ok') {
//           setState(() {
//             balance = data['balance'].toString();
//             trips = data['trips'].toString();
//           });
//         } else {
//           Fluttertoast.showToast(msg: 'Not Found');
//         }
//       } else {
//         Fluttertoast.showToast(msg: 'Network Error');
//       }
//     } catch (e) {
//       Fluttertoast.showToast(msg: e.toString());
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     double screenWidth = MediaQuery.of(context).size.width;
//     double screenHeight = MediaQuery.of(context).size.height;
//
//     return Scaffold(
//       backgroundColor: Color(0xFFF8F8F8), // Clean, light background
//       appBar: PreferredSize(
//         preferredSize: Size.fromHeight(100),
//         child: AppBar(
//           automaticallyImplyLeading: false,
//           backgroundColor: Colors.blueAccent,
//           elevation: 0,
//           title: Padding(
//             padding: const EdgeInsets.symmetric(vertical: 12),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Text(
//                   'DIGI-PASS',
//                   style: TextStyle(
//                     fontSize: 24,
//                     fontWeight: FontWeight.bold,
//                     color: Colors.white,
//                   ),
//                 ),
//                 GestureDetector(
//                   onTap: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(builder: (context) => UserProfile(title: '')),
//                     );
//                   },
//                   child: CircleAvatar(
//                     backgroundImage: NetworkImage(image),
//                     radius: 30,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//       body: Column(
//         children: [
//           Padding(
//             padding: const EdgeInsets.all(16),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 _buildCard("Trips", trips, Icons.directions_bus_filled_outlined),
//                 _buildCard("Balance", balance, Icons.account_balance_wallet_outlined),
//               ],
//             ),
//           ),
//           Expanded(
//             child: Padding(
//               padding: const EdgeInsets.all(16),
//               child: Column(
//                 children: [
//                   _buildQuickAccessTile(
//                     icon: Icons.calendar_today_outlined,
//                     label: "Attendance",
//                     onTap: () {
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(builder: (context) => AttendanceCalendar()),
//                       );
//                     },
//                   ),
//                   _buildQuickAccessTile(
//                     icon: Icons.directions_bus_filled_outlined,
//                     label: "Track Bus",
//                     onTap: () async {
//                       final pref = await SharedPreferences.getInstance();
//                       String ip = pref.getString("url").toString();
//                       String url = ip + "stud_view_map";
//                       var data = await http.post(Uri.parse(url), body: {
//                         'lid': pref.getString("lid").toString()
//                       });
//
//                       var jsondata = json.decode(data.body);
//                       String status = jsondata['status'];
//
//                       var lat = jsondata["latitude"];
//                       var lon = jsondata["longitude"];
//
//                       Uri googleMapsUrl = Uri.parse('https://www.google.com/maps/search/?api=1&query=$lat,$lon');
//
//                       if (await canLaunchUrl(googleMapsUrl)) {
//                         await launchUrl(googleMapsUrl, mode: LaunchMode.externalApplication);
//                       } else {
//                         throw 'Could not launch $googleMapsUrl';
//                       }
//                     },
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//       bottomNavigationBar: BottomAppBar(
//         color: Colors.white,
//         elevation: 10,
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.spaceAround,
//           children: [
//             _bottomNavItem(Icons.home_outlined, "Home", 0),
//             _bottomNavItem(Icons.feedback_outlined, "Complaints", 1),
//             _bottomNavItem(Icons.payment_outlined, "Payments", 2),
//             _bottomNavItem(Icons.notifications_outlined, "Notifications", 3),
//           ],
//         ),
//       ),
//       floatingActionButton: FloatingActionButton(
//         onPressed: () {
//           Navigator.push(context, MaterialPageRoute(builder: (context) => QRPage(title: '')));
//         },
//         child: Icon(Icons.qr_code_scanner),
//         backgroundColor: Colors.blueAccent,
//       ),
//       floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
//     );
//   }
//
//   Widget _buildCard(String title, String value, IconData icon) {
//     return Container(
//       width: (MediaQuery.of(context).size.width - 48) / 2,
//       height: 140,
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(20),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.grey.withOpacity(0.2),
//             blurRadius: 10,
//             spreadRadius: 5,
//           ),
//         ],
//       ),
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Icon(icon, size: 40, color: Colors.blueAccent),
//           SizedBox(height: 10),
//           Text(
//             value,
//             style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
//           ),
//           SizedBox(height: 10),
//           Text(
//             title,
//             style: TextStyle(fontSize: 18, color: Colors.grey),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildQuickAccessTile({required IconData icon, required String label, required VoidCallback onTap}) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         margin: const EdgeInsets.symmetric(vertical: 10),
//         padding: const EdgeInsets.all(16),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(15),
//           boxShadow: [
//             BoxShadow(
//               color: Colors.grey.withOpacity(0.2),
//               blurRadius: 8,
//               spreadRadius: 4,
//             ),
//           ],
//         ),
//         child: Row(
//           children: [
//             Icon(icon, color: Colors.blueAccent, size: 30),
//             SizedBox(width: 20),
//             Text(
//               label,
//               style: TextStyle(
//                 fontSize: 18,
//                 fontWeight: FontWeight.w600,
//                 color: Colors.black87,
//               ),
//             ),
//             Spacer(),
//             Icon(Icons.arrow_forward_ios, size: 20, color: Colors.grey),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _bottomNavItem(IconData icon, String label, int index) {
//     return GestureDetector(
//       onTap: () => _onItemTapped(index),
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Icon(
//             icon,
//             size: 28,
//             color: _selectedIndex == index ? Colors.blueAccent : Colors.grey,
//           ),
//           Text(
//             label,
//             style: TextStyle(
//               color: _selectedIndex == index ? Colors.blueAccent : Colors.grey,
//               fontWeight: FontWeight.bold,
//               fontSize: 12,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
//

// import 'package:digipass/payment.dart';
// import 'package:digipass/sendcomplaints.dart';
// import 'package:digipass/sstudsendcomplaint.dart';
// import 'package:digipass/track.dart';
// import 'package:flutter/material.dart';
// import 'package:digipass/view_prof_new.dart';
// import 'package:digipass/viewnotification.dart';
// import 'package:url_launcher/url_launcher.dart';
// import 'QR.dart';
// import 'calender.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
// import 'dart:convert';
// import 'package:fluttertoast/fluttertoast.dart';
//
// class UserHome extends StatefulWidget {
//   const UserHome({super.key});
//
//   @override
//   State<UserHome> createState() => _UserHomeState();
// }
//
// class _UserHomeState extends State<UserHome> {
//   int _selectedIndex = 0;
//   String busRoute = 'BUSROUTE';
//   String qr = 'qr';
//   String name = 'name';
//   String email = 'email';
//   String phone = 'phone';
//   String admissions = 'admissions';
//   String address = 'address';
//   String department = 'department';
//   String batch = 'batch';
//   String image = 'photo';
//   String balance = "";
//   String trips = "10";
//
//   @override
//   void initState() {
//     super.initState();
//     fetchData();
//     fetchbalance();
//   }
//
//   void _onItemTapped(int index) {
//     setState(() {
//       _selectedIndex = index;
//     });
//
//     switch (index) {
//       case 0:
//         break;
//       case 1:
//         Navigator.push(
//           context,
//           MaterialPageRoute(builder: (context) => stud_complaint()),
//         );
//         break;
//       case 2:
//         Navigator.push(
//           context,
//           MaterialPageRoute(builder: (context) => ViewPaymentApp()),
//         );
//         break;
//       case 3:
//         Navigator.push(
//           context,
//           MaterialPageRoute(builder: (context) => viewnotification()),
//         );
//         break;
//     }
//   }
//
//   void fetchData() async {
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     String url = prefs.getString('url') ?? '';
//     String lid = prefs.getString('lid') ?? '';
//     final responseUrl = Uri.parse("$url/student_view_profile");
//
//     try {
//       final response = await http.post(responseUrl, body: {'lid': lid});
//       if (response.statusCode == 200) {
//         final data = jsonDecode(response.body);
//         if (data['status'] == 'ok') {
//           setState(() {
//             busRoute = data['BUSROUTE'].toString();
//             email = data['email'].toString();
//             name = data['name'].toString();
//             phone = data['phone'].toString();
//             admissions = data['admissions'].toString();
//             address = data['address'].toString();
//             department = data['department'].toString();
//             batch = data['batch'].toString();
//             qr = "${prefs.getString('imgurl2') ?? ''}${data['qr']}";
//             image = "${prefs.getString('imgurl2') ?? ''}${data['photo']}";
//           });
//         } else {
//           Fluttertoast.showToast(msg: 'Not Found');
//         }
//       } else {
//         Fluttertoast.showToast(msg: 'Network Error');
//       }
//     } catch (e) {
//       Fluttertoast.showToast(msg: e.toString());
//     }
//   }
//
//   void fetchbalance() async {
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     String url = prefs.getString('url') ?? '';
//     String lid = prefs.getString('lid') ?? '';
//     final responseUrl = Uri.parse("$url/displaybalance");
//
//     try {
//       final response = await http.post(responseUrl, body: {'lid': lid});
//       if (response.statusCode == 200) {
//         final data = jsonDecode(response.body);
//         if (data['status'] == 'ok') {
//           setState(() {
//             balance = data['balance'].toString();
//             trips = data['trips'].toString();
//           });
//         } else {
//           Fluttertoast.showToast(msg: 'Not Found');
//         }
//       } else {
//         Fluttertoast.showToast(msg: 'Network Error');
//       }
//     } catch (e) {
//       Fluttertoast.showToast(msg: e.toString());
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     double screenWidth = MediaQuery.of(context).size.width;
//     double screenHeight = MediaQuery.of(context).size.height;
//
//     return Scaffold(
//       backgroundColor: Color(0xFFF4F6F9), // A soft, light grayish-blue background
//       appBar: PreferredSize(
//         preferredSize: Size.fromHeight(100),
//         child: AppBar(
//           automaticallyImplyLeading: false,
//           backgroundColor: Colors.transparent, // Transparent background
//           elevation: 0,
//           title: Padding(
//             padding: const EdgeInsets.symmetric(vertical: 12),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Text(
//                   'DIGI-PASS',
//                   style: TextStyle(
//                     fontSize: 24,
//                     fontWeight: FontWeight.bold,
//                     color: Colors.blueAccent,
//                   ),
//                 ),
//                 GestureDetector(
//                   onTap: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(builder: (context) => UserProfile(title: '')),
//                     );
//                   },
//                   child: CircleAvatar(
//                     backgroundImage: NetworkImage(image),
//                     radius: 30,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//       body: Column(
//         children: [
//           Padding(
//             padding: const EdgeInsets.all(16),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 _buildTravelCard("Remaining Trips", trips, Icons.directions_bus_filled),
//                 _buildTravelCard("Balance", balance, Icons.account_balance_wallet),
//               ],
//             ),
//           ),
//           Expanded(
//             child: Padding(
//               padding: const EdgeInsets.all(16),
//               child: Column(
//                 children: [
//                   _buildCard(
//                     icon: Icons.calendar_today_outlined,
//                     label: "Attendance",
//                     onTap: () {
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(builder: (context) => AttendanceCalendar()),
//                       );
//                     },
//                   ),
//                   _buildCard(
//                     icon: Icons.location_on_outlined,
//                     label: "Track Bus",
//                     onTap: () async {
//                       final pref = await SharedPreferences.getInstance();
//                       String ip = pref.getString("url").toString();
//                       String url = ip + "stud_view_map";
//                       var data = await http.post(Uri.parse(url), body: {
//                         'lid': pref.getString("lid").toString()
//                       });
//
//                       var jsondata = json.decode(data.body);
//                       String status = jsondata['status'];
//
//                       var lat = jsondata["latitude"];
//                       var lon = jsondata["longitude"];
//
//                       Uri googleMapsUrl = Uri.parse('https://www.google.com/maps/search/?api=1&query=$lat,$lon');
//
//                       if (await canLaunchUrl(googleMapsUrl)) {
//                         await launchUrl(googleMapsUrl, mode: LaunchMode.externalApplication);
//                       } else {
//                         throw 'Could not launch $googleMapsUrl';
//                       }
//                     },
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//       bottomNavigationBar: BottomAppBar(
//         color: Color(0xFFEBF1F6),
//         elevation: 10,
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.spaceAround,
//           children: [
//             _bottomNavItem(Icons.home_outlined, "Home", 0),
//             _bottomNavItem(Icons.feedback_outlined, "Complaints", 1),
//             _bottomNavItem(Icons.payment_outlined, "Payments", 2),
//             _bottomNavItem(Icons.notifications_outlined, "Notifications", 3),
//           ],
//         ),
//       ),
//       floatingActionButton: FloatingActionButton(
//         onPressed: () {
//           Navigator.push(context, MaterialPageRoute(builder: (context) => QRPage(title: '')));
//         },
//         child: Icon(Icons.qr_code_scanner),
//         backgroundColor: Colors.blueAccent,
//       ),
//       floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
//     );
//   }
//
//   Widget _buildTravelCard(String title, String value, IconData icon) {
//     return Container(
//       width: (MediaQuery.of(context).size.width - 48) / 2,
//       height: 140,
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(15),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.1),
//             blurRadius: 10,
//             spreadRadius: 5,
//           ),
//         ],
//       ),
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Icon(icon, size: 40, color: Colors.blueAccent),
//           SizedBox(height: 10),
//           Text(
//             value,
//             style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.blueAccent),
//           ),
//           SizedBox(height: 10),
//           Text(
//             title,
//             style: TextStyle(fontSize: 18, color: Colors.black54),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildCard({required IconData icon, required String label, required VoidCallback onTap}) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         margin: const EdgeInsets.symmetric(vertical: 10),
//         padding: const EdgeInsets.all(16),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(15),
//           boxShadow: [
//             BoxShadow(
//               color: Colors.black.withOpacity(0.1),
//               blurRadius: 5,
//               spreadRadius: 2,
//             ),
//           ],
//         ),
//         child: Row(
//           children: [
//             Icon(icon, color: Colors.blueAccent, size: 30),
//             SizedBox(width: 20),
//             Text(
//               label,
//               style: TextStyle(
//                 fontSize: 18,
//                 fontWeight: FontWeight.w600,
//                 color: Colors.black87,
//               ),
//             ),
//             Spacer(),
//             Icon(Icons.arrow_forward_ios, size: 20, color: Colors.blueAccent),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _bottomNavItem(IconData icon, String label, int index) {
//     return GestureDetector(
//       onTap: () => _onItemTapped(index),
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Icon(
//             icon,
//             size: 28,
//             color: _selectedIndex == index ? Colors.blueAccent : Colors.grey,
//           ),
//           Text(
//             label,
//             style: TextStyle(
//               color: _selectedIndex == index ? Colors.blueAccent : Colors.grey,
//               fontWeight: FontWeight.bold,
//               fontSize: 12,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
