// import 'dart:convert';
// import 'package:digipass/Paymentprocess.dart';
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:shared_preferences/shared_preferences.dart';
//
//
//
// void main() {
//   runApp(const ViewPaymentApp());
// }
//
// class ViewPaymentApp extends StatelessWidget {
//   const ViewPaymentApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'View Payments',
//       theme: ThemeData(
//         primarySwatch: Colors.deepOrange,
//       ),
//       home: const ViewPaymentPage(title: 'Payments'),
//     );
//   }
// }
//
// class ViewPaymentPage extends StatefulWidget {
//   const ViewPaymentPage({super.key, required this.title});
//   final String title;
//
//   @override
//   State<ViewPaymentPage> createState() => _ViewPaymentPageState();
// }
//
// class _ViewPaymentPageState extends State<ViewPaymentPage> {
//   List<String> paymentIds = [];
//   List<String> paymentDates = [];
//   List<String> paymentAmounts = [];
//   bool isLoading = true;
//
//   @override
//   void initState() {
//     super.initState();
//     fetchPayments();
//   }
//
//   Future<void> fetchPayments() async {
//     List<String> ids = [];
//     List<String> dates = [];
//     List<String> amounts = [];
//
//     try {
//       final pref = await SharedPreferences.getInstance();
//       String? ip = pref.getString("url");
//
//       // Check if the IP is not null
//       if (ip != null && ip.isNotEmpty) {
//         String url = ip+"student_view_payment";
//
//         var response = await http.post(Uri.parse(url), body: {
//           'lid':pref.getString("lid")
//         });
//
//         // Check if response is valid
//         if (response.statusCode == 200) {
//           var jsonData = json.decode(response.body);
//
//           if (jsonData['task'] == 'ok') {
//             var payments = jsonData['data'];
//             for (var payment in payments) {
//               ids.add(payment['id'].toString());
//               dates.add(payment['date'].toString());
//               amounts.add(payment['amount'].toString());
//             }
//
//             setState(() {
//               paymentIds = ids;
//               paymentDates = dates;
//               paymentAmounts = amounts;
//               isLoading = false;
//             });
//           } else {
//             throw Exception('Error fetching payments');
//           }
//         } else {
//           throw Exception('Server Error: ${response.statusCode}');
//         }
//       } else {
//         throw Exception('URL is null or empty');
//       }
//     } catch (e) {
//       print("Error fetching payments: $e");
//       setState(() {
//         isLoading = false;
//       });
//     }
//   }
//
//   void _addNewPayment() {
//     // Logic to add a new payment goes here
//     // For demonstration purposes, we'll just show a dialog
//     showDialog(
//       context: context,
//       builder: (context) {
//         return AlertDialog(
//           title: const Text('Add New Payment'),
//           content: const Text('Functionality to add new payment will be implemented here.'),
//           actions: <Widget>[
//             TextButton(
//               onPressed: () async {
//
//                 final sh = await SharedPreferences.getInstance();
//                 String url = sh.getString("url").toString();
//                 print("okkkkkkkkkkkkkkkkk");
//                 var data = await http.post(
//                     Uri.parse(url+"student_add_payment"),
//                     body: {'lid':sh.getString("lid"),
//
//                     });
//                 var jasondata = json.decode(data.body);
//                 String status=jasondata['task'].toString();
//
//                 if(status=="ok") {
//              sh.setString("fee", jasondata['fee'].toString());
//              // Navigator.of(context).pop();
//              Navigator.push(
//                context,
//                MaterialPageRoute(builder: (context) => PaymentScreen()),
//              );
//                 }
//                 else{
//                   print("error");
//
//                 }
//
//
//
//               },
//               child: const Text('OK'),
//             ),
//           ],
//         );
//       },
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text(
//           "Payments",
//           style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
//         ),
//         backgroundColor: Colors.blue,
//         centerTitle: true,
//       ),
//       body: isLoading
//           ? const Center(child: CircularProgressIndicator())
//           : paymentIds.isEmpty
//           ? const Center(child: Text('No payments available'))
//           : ListView.builder(
//         itemCount: paymentIds.length,
//         padding: const EdgeInsets.all(16.0),
//         itemBuilder: (BuildContext context, int index) {
//           return PaymentCard(
//             date: paymentDates[index],
//             amount: paymentAmounts[index],
//           );
//         },
//       ),
//       floatingActionButton: FloatingActionButton(
//         onPressed: _addNewPayment,
//         tooltip: 'Add Payment',
//         child: const Icon(Icons.add, size: 80),
//       ),
//     );
//   }
// }
//
// class PaymentCard extends StatelessWidget {
//   final String date;
//   final String amount;
//
//   const PaymentCard({
//     Key? key,
//     required this.date,
//     required this.amount,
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
//                     color: Colors.deepOrange,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 10),
//             // Payment amount
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 const Text(
//                   "Amount Paid:",
//                   style: TextStyle(
//                     fontSize: 16,
//                     fontWeight: FontWeight.bold,
//                     color: Colors.black54,
//                   ),
//                 ),
//                 Text(
//                   '\$${amount}', // Assuming amount is in dollars
//                   style: const TextStyle(
//                     fontSize: 16,
//                     color: Colors.deepOrange,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 20),
//           ],
//         ),
//       ),
//     );
//   }
// }
// import 'dart:convert';
// import 'package:digipass/Paymentprocess.dart';
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:shared_preferences/shared_preferences.dart';
//
// void main() {
//   runApp(const ViewPaymentApp());
// }
//
// class ViewPaymentApp extends StatelessWidget {
//   const ViewPaymentApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'View Payments',
//       theme: ThemeData(
//         primarySwatch: Colors.deepOrange,
//       ),
//       home: const ViewPaymentPage(title: 'Payments'),
//     );
//   }
// }
//
// class ViewPaymentPage extends StatefulWidget {
//   const ViewPaymentPage({super.key, required this.title});
//   final String title;
//
//   @override
//   State<ViewPaymentPage> createState() => _ViewPaymentPageState();
// }
//
// class _ViewPaymentPageState extends State<ViewPaymentPage> {
//   List<String> paymentIds = [];
//   List<String> paymentDates = [];
//   List<String> paymentAmounts = [];
//   bool isLoading = true;
//
//   @override
//   void initState() {
//     super.initState();
//     fetchPayments();
//   }
//
//   Future<void> fetchPayments() async {
//     List<String> ids = [];
//     List<String> dates = [];
//     List<String> amounts = [];
//
//     try {
//       final pref = await SharedPreferences.getInstance();
//       String? ip = pref.getString("url");
//
//       // Check if the IP is not null
//       if (ip != null && ip.isNotEmpty) {
//         String url = ip + "student_view_payment";
//
//         var response = await http.post(Uri.parse(url), body: {
//           'lid': pref.getString("lid"),
//         });
//
//         // Check if response is valid
//         if (response.statusCode == 200) {
//           var jsonData = json.decode(response.body);
//
//           if (jsonData['task'] == 'ok') {
//             var payments = jsonData['data'];
//             for (var payment in payments) {
//               ids.add(payment['id'].toString());
//               dates.add(payment['date'].toString());
//               amounts.add(payment['amount'].toString());
//             }
//
//             setState(() {
//               paymentIds = ids;
//               paymentDates = dates;
//               paymentAmounts = amounts;
//               isLoading = false;
//             });
//           } else {
//             throw Exception('Error fetching payments');
//           }
//         } else {
//           throw Exception('Server Error: ${response.statusCode}');
//         }
//       } else {
//         throw Exception('URL is null or empty');
//       }
//     } catch (e) {
//       print("Error fetching payments: $e");
//       setState(() {
//         isLoading = false;
//       });
//     }
//   }
//
//   void _addNewPayment() {
//     // Logic to add a new payment goes here
//     // For demonstration purposes, we'll just show a dialog
//     showDialog(
//       context: context,
//       builder: (context) {
//         return AlertDialog(
//           title: const Text('Add New Payment'),
//           content: const Text(
//               'Functionality to add new payment will be implemented here.'),
//           actions: <Widget>[
//             TextButton(
//               onPressed: () async {
//                 final sh = await SharedPreferences.getInstance();
//                 String url = sh.getString("url").toString();
//                 print("okkkkkkkkkkkkkkkkk");
//                 var data = await http.post(Uri.parse(url + "student_add_payment"), body: {
//                   'lid': sh.getString("lid"),
//                 });
//                 var jasondata = json.decode(data.body);
//                 String status = jasondata['task'].toString();
//
//                 if (status == "ok") {
//                   sh.setString("fee", jasondata['fee'].toString());
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(builder: (context) => PaymentScreen()),
//                   );
//                 } else {
//                   print("error");
//                 }
//               },
//               child: const Text('OK'),
//             ),
//           ],
//         );
//       },
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text(
//           "Payments",
//           style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
//         ),
//         backgroundColor: Colors.blue,
//         centerTitle: true,
//       ),
//       body: isLoading
//           ? const Center(child: CircularProgressIndicator())
//           : paymentIds.isEmpty
//           ? const Center(child: Text('No payments available'))
//           : ListView.builder(
//         itemCount: paymentIds.length,
//         padding: const EdgeInsets.all(16.0),
//         itemBuilder: (BuildContext context, int index) {
//           return PaymentCard(
//             date: paymentDates[index],
//             amount: paymentAmounts[index],
//           );
//         },
//       ),
//       floatingActionButton: Container(
//         width: 100, // Increased width
//         height: 100, // Increased height
//         child: FloatingActionButton(
//           onPressed: _addNewPayment,
//           tooltip: 'Add Payment',
//           backgroundColor: Colors.deepOrange, // Changed color to deep orange
//           child: const Icon(Icons.add, size: 60), // Adjusted icon size
//         ),
//       ),
//     );
//   }
// }
//
// class PaymentCard extends StatelessWidget {
//   final String date;
//   final String amount;
//
//   const PaymentCard({
//     Key? key,
//     required this.date,
//     required this.amount,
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
//                     color: Colors.deepOrange,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 10),
//             // Payment amount
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 const Text(
//                   "Amount Paid:",
//                   style: TextStyle(
//                     fontSize: 16,
//                     fontWeight: FontWeight.bold,
//                     color: Colors.black54,
//                   ),
//                 ),
//                 Text(
//                   '\$${amount}', // Assuming amount is in dollars
//                   style: const TextStyle(
//                     fontSize: 16,
//                     color: Colors.deepOrange,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 20),
//           ],
//         ),
//       ),
//     );
//   }
// }
// import 'dart:convert';
// import 'package:digipass/Paymentprocess.dart';
// import 'package:digipass/QR.dart';
// import 'package:digipass/home.dart';
// import 'package:digipass/sstudsendcomplaint.dart';
// import 'package:digipass/viewnotification.dart';
// import 'package:digipass/viewstuddemo.dart';
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:shared_preferences/shared_preferences.dart';
//
// void main() {
//   runApp(const ViewPaymentApp());
// }
//
// class ViewPaymentApp extends StatelessWidget {
//   const ViewPaymentApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'View Payments',
//       theme: ThemeData(
//         primarySwatch: Colors.deepOrange,
//       ),
//       home: const ViewPaymentPage(title: 'Payments'),
//     );
//   }
// }
//
// class ViewPaymentPage extends StatefulWidget {
//   const ViewPaymentPage({super.key, required this.title});
//   final String title;
//
//   @override
//   State<ViewPaymentPage> createState() => _ViewPaymentPageState();
// }
//
// class _ViewPaymentPageState extends State<ViewPaymentPage> {
//   List<String> paymentIds = [];
//   List<String> paymentDates = [];
//   List<String> paymentAmounts = [];
//   bool isLoading = true;
//
//   @override
//   void initState() {
//     super.initState();
//     fetchPayments();
//   }
//
//   int _selectedIndex = 2;
//
//   void _onItemTapped(int index) {
//     setState(() {
//       _selectedIndex = index;
//     });
//
//     switch (index) {
//       case 0:
//     Navigator.push(
//     context,
//     MaterialPageRoute(builder: (context) => UserHome()),
//     );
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
//   Future<void> fetchPayments() async {
//     List<String> ids = [];
//     List<String> dates = [];
//     List<String> amounts = [];
//
//     try {
//       final pref = await SharedPreferences.getInstance();
//       String? ip = pref.getString("url");
//
//       // Check if the IP is not null
//       if (ip != null && ip.isNotEmpty) {
//         String url = ip + "student_view_payment";
//
//         var response = await http.post(Uri.parse(url), body: {
//           'lid': pref.getString("lid"),
//         });
//
//         // Check if response is valid
//         if (response.statusCode == 200) {
//           var jsonData = json.decode(response.body);
//
//           if (jsonData['task'] == 'ok') {
//             var payments = jsonData['data'];
//             for (var payment in payments) {
//               ids.add(payment['id'].toString());
//               dates.add(payment['date'].toString());
//               amounts.add(payment['amount'].toString());
//             }
//
//             setState(() {
//               paymentIds = ids;
//               paymentDates = dates;
//               paymentAmounts = amounts;
//               isLoading = false;
//             });
//           } else {
//             throw Exception('Error fetching payments');
//           }
//         } else {
//           throw Exception('Server Error: ${response.statusCode}');
//         }
//       } else {
//         throw Exception('URL is null or empty');
//       }
//     } catch (e) {
//       print("Error fetching payments: $e");
//       setState(() {
//         isLoading = false;
//       });
//     }
//   }
//
//   void _addNewPayment() {
//     // Logic to add a new payment goes here
//     // For demonstration purposes, we'll just show a dialog
//     showDialog(
//       context: context,
//       builder: (context) {
//         return AlertDialog(
//           title: const Text('Add New Payment'),
//           content: const Text(
//               'Are you sure to continue this process'),
//           actions: <Widget>[
//             TextButton(
//               onPressed: () async {
//                 final sh = await SharedPreferences.getInstance();
//                 String url = sh.getString("url").toString();
//                 print("okkkkkkkkkkkkkkkkk");
//                 var data = await http.post(Uri.parse(url + "student_add_payment"), body: {
//                   'lid': sh.getString("lid"),
//                 });
//                 var jasondata = json.decode(data.body);
//                 String status = jasondata['task'].toString();
//
//                 if (status == "ok") {
//                   sh.setString("fee", jasondata['fee'].toString());
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(builder: (context) => PaymentScreen()),
//                   );
//                 } else {
//                   print("error");
//                 }
//               },
//               child: const Text('OK'),
//             ),
//           ],
//         );
//       },
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text(
//           "Payments",
//           style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
//         ),
//         backgroundColor: Colors.blue,
//         centerTitle: true,
//       ),
//       body: Stack(
//         children: [
//           isLoading
//               ? const Center(child: CircularProgressIndicator())
//               : paymentIds.isEmpty
//               ? const Center(child: Text('No payments available'))
//               : ListView.builder(
//             itemCount: paymentIds.length,
//             padding: const EdgeInsets.all(16.0),
//             itemBuilder: (BuildContext context, int index) {
//               return PaymentCard(
//                 date: paymentDates[index],
//                 amount: paymentAmounts[index],
//               );
//             },
//           ),
//           Align(
//             alignment: Alignment.bottomRight,
//             child: Container(
//               margin: const EdgeInsets.only(bottom: 40), // Adjust bottom margin
//               width: 70, // Increased width
//               height: 70, // Increased height
//               child: FloatingActionButton(
//                 onPressed: _addNewPayment,
//                 tooltip: 'Add Payment',
//                 backgroundColor: Colors.blue, // Changed color to deep orange
//                 child: const Icon(Icons.currency_rupee_rounded, size: 40,color: Colors.black,), // Adjusted icon size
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
//     );
//   }
//   // Bottom Navigation Bar with Home, Complaint, Payment, and Notifications Icons
//   Widget _buildBottomNavigationBar() {
//     return BottomAppBar(
//       shape: CircularNotchedRectangle(),
//       notchMargin: 8,
//       child: Container(
//         height: 60,
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//           children: [
//             _buildOutlinedIconButton(Icons.home_outlined, "Home", 0),
//             _buildOutlinedIconButton(Icons.feedback, "Complaint", 1),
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
//       icon: Icon(icon, color: _selectedIndex == index ? Colors.blue : Colors.grey),
//       onPressed: () => _onItemTapped(index),
//       tooltip: label,
//     );
//   }
//
// }
//
// class PaymentCard extends StatelessWidget {
//   final String date;
//   final String amount;
//
//   const PaymentCard({
//     Key? key,
//     required this.date,
//     required this.amount,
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
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 10),
//             // Payment amount
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 const Text(
//                   "Amount Paid:",
//                   style: TextStyle(
//                     fontSize: 16,
//                     fontWeight: FontWeight.bold,
//                     color: Colors.black54,
//                   ),
//                 ),
//                 Text(
//                   '\$${amount}', // Assuming amount is in dollars
//                   style: const TextStyle(
//                     fontSize: 16,
//                     color: Colors.deepOrange,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 20),
//           ],
//         ),
//       ),
//     );
//   }
//
// }
// import 'dart:convert';
// import 'package:digipass/Paymentprocess.dart';
// import 'package:digipass/QR.dart';
// import 'package:digipass/home.dart';
// import 'package:digipass/sstudsendcomplaint.dart';
// import 'package:digipass/viewnotification.dart';
// import 'package:digipass/viewstuddemo.dart';
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:shared_preferences/shared_preferences.dart';
//
// void main() {
//   runApp(const ViewPaymentApp());
// }
//
// class ViewPaymentApp extends StatelessWidget {
//   const ViewPaymentApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'View Payments',
//       theme: ThemeData(
//         primarySwatch: Colors.deepOrange,
//       ),
//       home: const ViewPaymentPage(title: 'Payments'),
//     );
//   }
// }
//
// class ViewPaymentPage extends StatefulWidget {
//   const ViewPaymentPage({super.key, required this.title});
//   final String title;
//
//   @override
//   State<ViewPaymentPage> createState() => _ViewPaymentPageState();
// }
//
// class _ViewPaymentPageState extends State<ViewPaymentPage> {
//   List<String> paymentIds = [];
//   List<String> paymentDates = [];
//   List<String> paymentAmounts = [];
//   bool isLoading = true;
//
//   @override
//   void initState() {
//     super.initState();
//     fetchPayments();
//   }
//
//   int _selectedIndex = 2;
//
//   void _onItemTapped(int index) {
//     setState(() {
//       _selectedIndex = index;
//     });
//
//     switch (index) {
//       case 0:
//         Navigator.push(
//           context,
//           MaterialPageRoute(builder: (context) => UserHome()),
//         );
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
//   Future<void> fetchPayments() async {
//     List<String> ids = [];
//     List<String> dates = [];
//     List<String> amounts = [];
//
//     try {
//       final pref = await SharedPreferences.getInstance();
//       String? ip = pref.getString("url");
//
//       if (ip != null && ip.isNotEmpty) {
//         String url = ip + "student_view_payment";
//
//         var response = await http.post(Uri.parse(url), body: {
//           'lid': pref.getString("lid"),
//         });
//
//         if (response.statusCode == 200) {
//           var jsonData = json.decode(response.body);
//
//           if (jsonData['task'] == 'ok') {
//             var payments = jsonData['data'];
//             for (var payment in payments) {
//               ids.add(payment['id'].toString());
//               dates.add(payment['date'].toString());
//               amounts.add(payment['amount'].toString());
//             }
//
//             setState(() {
//               paymentIds = ids;
//               paymentDates = dates;
//               paymentAmounts = amounts;
//               isLoading = false;
//             });
//           } else {
//             throw Exception('Error fetching payments');
//           }
//         } else {
//           throw Exception('Server Error: ${response.statusCode}');
//         }
//       } else {
//         throw Exception('URL is null or empty');
//       }
//     } catch (e) {
//       print("Error fetching payments: $e");
//       setState(() {
//         isLoading = false;
//       });
//     }
//   }
//
//   void _addNewPayment() {
//     showDialog(
//       context: context,
//       builder: (context) {
//         return AlertDialog(
//           title: const Text('Add New Payment'),
//           content: const Text('Are you sure to continue this process'),
//           actions: <Widget>[
//             TextButton(
//               onPressed: () async {
//                 final sh = await SharedPreferences.getInstance();
//                 String url = sh.getString("url").toString();
//                 var data = await http.post(Uri.parse(url + "student_add_payment"), body: {
//                   'lid': sh.getString("lid"),
//                 });
//                 var jasondata = json.decode(data.body);
//                 String status = jasondata['task'].toString();
//
//                 if (status == "ok") {
//                   sh.setString("fee", jasondata['fee'].toString());
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(builder: (context) => PaymentScreen()),
//                   );
//                 } else {
//                   print("error");
//                 }
//               },
//               child: const Text('OK'),
//             ),
//           ],
//         );
//       },
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text(
//           "Payments",
//           style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
//         ),
//         backgroundColor: Colors.blue,
//         centerTitle: true,
//       ),
//       body: Stack(
//         children: [
//           isLoading
//               ? const Center(child: CircularProgressIndicator())
//               : paymentIds.isEmpty
//               ? const Center(child: Text('No payments available'))
//               : ListView.builder(
//             itemCount: paymentIds.length,
//             padding: const EdgeInsets.all(16.0),
//             itemBuilder: (BuildContext context, int index) {
//               return PaymentCard(
//                 date: paymentDates[index],
//                 amount: paymentAmounts[index],
//               );
//             },
//           ),
//           Align(
//             alignment: Alignment.bottomRight,
//             child: Container(
//               margin: const EdgeInsets.only(bottom: 40),
//               width: 70,
//               height: 70,
//               child: FloatingActionButton(
//                 onPressed: _addNewPayment,
//                 tooltip: 'Add Payment',
//                 backgroundColor: Colors.blue,
//                 child: const Icon(Icons.currency_rupee_rounded, size: 40, color: Colors.black),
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
//       child: Container(
//         height: 60,
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//           children: [
//             _buildOutlinedIconButton(Icons.home_outlined, "Home", 0),
//             _buildOutlinedIconButton(Icons.feedback, "Complaint", 1),
//             SizedBox(width: 40),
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
//       icon: Icon(icon, color: _selectedIndex == index ? Colors.blue : Colors.grey),
//       onPressed: () => _onItemTapped(index),
//       tooltip: label,
//     );
//   }
// }
//
// class PaymentCard extends StatelessWidget {
//   final String date;
//   final String amount;
//
//   const PaymentCard({
//     Key? key,
//     required this.date,
//     required this.amount,
//   }) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return Card(
//       elevation: 6,
//       margin: const EdgeInsets.only(bottom: 0),  // Space between cards set to 0
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.circular(10),  // Slightly rounded corners
//       ),
//       color: Colors.grey[200],  // Light neutral background color
//       child: Padding(
//         padding: const EdgeInsets.all(20),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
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
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 10),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 const Text(
//                   "Amount Paid:",
//                   style: TextStyle(
//                     fontSize: 16,
//                     fontWeight: FontWeight.bold,
//                     color: Colors.black54,
//                   ),
//                 ),
//                 Text(
//                   '\$${amount}',
//                   style: const TextStyle(
//                     fontSize: 16,
//                     color: Colors.deepOrange,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 20),
//           ],
//         ),
//       ),
//     );
//   }
// }


// import 'dart:convert';
// import 'package:digipass/Paymentprocess.dart';
// import 'package:digipass/QR.dart';
// import 'package:digipass/home.dart';
// import 'package:digipass/sstudsendcomplaint.dart';
// import 'package:digipass/viewnotification.dart';
// import 'package:digipass/viewstuddemo.dart';
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:shared_preferences/shared_preferences.dart';
//
// void main() {
//   runApp(const ViewPaymentApp());
// }
//
// class ViewPaymentApp extends StatelessWidget {
//   const ViewPaymentApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'View Payments',
//       theme: ThemeData(
//         primarySwatch: Colors.deepOrange,
//       ),
//       home: const ViewPaymentPage(title: 'Payments'),
//     );
//   }
// }
//
// class ViewPaymentPage extends StatefulWidget {
//   const ViewPaymentPage({super.key, required this.title});
//   final String title;
//
//   @override
//   State<ViewPaymentPage> createState() => _ViewPaymentPageState();
// }
//
// class _ViewPaymentPageState extends State<ViewPaymentPage> {
//   List<String> paymentIds = [];
//   List<String> paymentDates = [];
//   List<String> paymentAmounts = [];
//   bool isLoading = true;
//
//   @override
//   void initState() {
//     super.initState();
//     fetchPayments();
//   }
//
//   int _selectedIndex = 2;
//
//   void _onItemTapped(int index) {
//     setState(() {
//       _selectedIndex = index;
//     });
//
//     switch (index) {
//       case 0:
//         Navigator.push(
//           context,
//           MaterialPageRoute(builder: (context) => UserHome()),
//         );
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
//   Future<void> fetchPayments() async {
//     List<String> ids = [];
//     List<String> dates = [];
//     List<String> amounts = [];
//
//     try {
//       final pref = await SharedPreferences.getInstance();
//       String? ip = pref.getString("url");
//
//       if (ip != null && ip.isNotEmpty) {
//         String url = ip + "student_view_payment";
//
//         var response = await http.post(Uri.parse(url), body: {
//           'lid': pref.getString("lid"),
//         });
//
//         if (response.statusCode == 200) {
//           var jsonData = json.decode(response.body);
//
//           if (jsonData['task'] == 'ok') {
//             var payments = jsonData['data'];
//             for (var payment in payments) {
//               ids.add(payment['id'].toString());
//               dates.add(payment['date'].toString());
//               amounts.add(payment['amount'].toString());
//             }
//
//             setState(() {
//               paymentIds = ids;
//               paymentDates = dates;
//               paymentAmounts = amounts;
//               isLoading = false;
//             });
//           } else {
//             throw Exception('Error fetching payments');
//           }
//         } else {
//           throw Exception('Server Error: ${response.statusCode}');
//         }
//       } else {
//         throw Exception('URL is null or empty');
//       }
//     } catch (e) {
//       print("Error fetching payments: $e");
//       setState(() {
//         isLoading = false;
//       });
//     }
//   }
//
//   void _addNewPayment() {
//     showDialog(
//       context: context,
//       builder: (context) {
//         return AlertDialog(
//           title: const Text('Add New Payment'),
//           content: const Text('Are you sure to continue this process'),
//           actions: <Widget>[
//             TextButton(
//               onPressed: () async {
//                 final sh = await SharedPreferences.getInstance();
//                 String url = sh.getString("url").toString();
//                 var data = await http.post(Uri.parse(url + "student_add_payment"), body: {
//                   'lid': sh.getString("lid"),
//                 });
//                 var jasondata = json.decode(data.body);
//                 String status = jasondata['task'].toString();
//
//                 if (status == "ok") {
//                   sh.setString("fee", jasondata['fee'].toString());
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(builder: (context) => PaymentScreen()),
//                   );
//                 } else {
//                   print("error");
//                 }
//               },
//               child: const Text('OK'),
//             ),
//           ],
//         );
//       },
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text(
//           "Payments",
//           style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
//         ),
//         backgroundColor: Colors.blue,
//         centerTitle: true,
//       ),
//       body: Stack(
//         children: [
//           isLoading
//               ? const Center(child: CircularProgressIndicator())
//               : paymentIds.isEmpty
//               ? const Center(child: Text('No payments available'))
//               : ListView.builder(
//             itemCount: paymentIds.length,
//             padding: const EdgeInsets.all(0), // Remove the padding around the list
//             itemBuilder: (BuildContext context, int index) {
//               return Column(
//                 children: [
//                   PaymentCard(
//                     date: paymentDates[index],
//                     amount: paymentAmounts[index],
//                   ),
//                   const Divider(color: Colors.black12), // Light black line between cards
//                 ],
//               );
//             },
//           ),
//           Align(
//             alignment: Alignment.bottomRight,
//             child: Container(
//               margin: const EdgeInsets.only(bottom: 40),
//               width: 70,
//               height: 70,
//               child: FloatingActionButton(
//                 onPressed: _addNewPayment,
//                 tooltip: 'Add Payment',
//                 backgroundColor: Colors.blue,
//                 child: const Icon(Icons.currency_rupee_rounded, size: 40, color: Colors.black),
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
//       child: Container(
//         height: 60,
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//           children: [
//             _buildOutlinedIconButton(Icons.home_outlined, "Home", 0),
//             _buildOutlinedIconButton(Icons.feedback, "Complaint", 1),
//             SizedBox(width: 40),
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
//       icon: Icon(icon, color: _selectedIndex == index ? Colors.blue : Colors.grey),
//       onPressed: () => _onItemTapped(index),
//       tooltip: label,
//     );
//   }
// }
//
// class PaymentCard extends StatelessWidget {
//   final String date;
//   final String amount;
//
//   const PaymentCard({
//     Key? key,
//     required this.date,
//     required this.amount,
//   }) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return Card(
//       elevation: 6,
//       margin: const EdgeInsets.all(0),  // No margin to fill the full width
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.circular(10),  // Slightly rounded corners
//       ),
//       color: Colors.grey[200],  // Light neutral background color
//       child: Padding(
//         padding: const EdgeInsets.all(20),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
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
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 10),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 const Text(
//                   "Amount Paid:",
//                   style: TextStyle(
//                     fontSize: 16,
//                     fontWeight: FontWeight.bold,
//                     color: Colors.black54,
//                   ),
//                 ),
//                 Text(
//                   '\$${amount}',
//                   style: const TextStyle(
//                     fontSize: 16,
//                     color: Colors.deepOrange,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 20),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'dart:convert';
import 'package:digipass/Paymentprocess.dart';
import 'package:digipass/QR.dart';
import 'package:digipass/home.dart';
import 'package:digipass/sstudsendcomplaint.dart';
import 'package:digipass/viewnotification.dart';
import 'package:digipass/viewstuddemo.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const ViewPaymentApp());
}

class ViewPaymentApp extends StatelessWidget {
  const ViewPaymentApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'View Payments',
      theme: ThemeData(
        primarySwatch: Colors.deepOrange,
      ),
      home: const ViewPaymentPage(title: 'Payments'),
    );
  }
}

class ViewPaymentPage extends StatefulWidget {
  const ViewPaymentPage({super.key, required this.title});
  final String title;

  @override
  State<ViewPaymentPage> createState() => _ViewPaymentPageState();
}

class _ViewPaymentPageState extends State<ViewPaymentPage> {
  List<String> paymentIds = [];
  List<String> paymentDates = [];
  List<String> paymentAmounts = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchPayments();
  }

  int _selectedIndex = 2;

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

  Future<void> fetchPayments() async {
    List<String> ids = [];
    List<String> dates = [];
    List<String> amounts = [];

    try {
      final pref = await SharedPreferences.getInstance();
      String? ip = pref.getString("url");

      if (ip != null && ip.isNotEmpty) {
        String url = ip + "student_view_payment";

        var response = await http.post(Uri.parse(url), body: {
          'lid': pref.getString("lid"),
        });

        if (response.statusCode == 200) {
          var jsonData = json.decode(response.body);

          if (jsonData['task'] == 'ok') {
            var payments = jsonData['data'];
            for (var payment in payments) {
              ids.add(payment['id'].toString());
              dates.add(payment['date'].toString());
              amounts.add(payment['amount'].toString());
            }

            setState(() {
              paymentIds = ids;
              paymentDates = dates;
              paymentAmounts = amounts;
              isLoading = false;
            });
          } else {
            throw Exception('Error fetching payments');
          }
        } else {
          throw Exception('Server Error: ${response.statusCode}');
        }
      } else {
        throw Exception('URL is null or empty');
      }
    } catch (e) {
      print("Error fetching payments: $e");
      setState(() {
        isLoading = false;
      });
    }
  }

  void _addNewPayment() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Add New Payment'),
          content: const Text('Are you sure to continue this process'),
          actions: <Widget>[
            TextButton(
              onPressed: () async {
                final sh = await SharedPreferences.getInstance();
                String url = sh.getString("url").toString();
                var data = await http.post(Uri.parse(url + "student_add_payment"), body: {
                  'lid': sh.getString("lid"),
                });
                var jasondata = json.decode(data.body);
                String status = jasondata['task'].toString();

                if (status == "ok") {
                  sh.setString("fee", jasondata['fee'].toString());
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => PaymentScreen()),
                  );
                } else {
                  print("error");
                }
              },
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDF6E3),
      appBar: AppBar(
        title: const Text(
          "Payments",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
          backgroundColor: const Color(0xFF2E4057),
        centerTitle: true,
      ),
      body: Stack(
        children: [
          isLoading
              ? const Center(child: CircularProgressIndicator())
              : paymentIds.isEmpty
              ? const Center(child: Text('No payments available'))
              : ListView.builder(
            itemCount: paymentIds.length,
            padding: const EdgeInsets.all(0), // No space between cards
            itemBuilder: (BuildContext context, int index) {
              return Column(
                children: [
                  PaymentCard(
                    date: paymentDates[index],
                    amount: paymentAmounts[index],
                  ),
                  const Divider(color: Colors.black45), // Darker line between cards
                ],
              );
            },
          ),
          Align(
            alignment: Alignment.bottomRight,
            child: Container(
              margin: const EdgeInsets.only(bottom: 40),
              width: 70,
              height: 70,
              child: FloatingActionButton(
                onPressed: _addNewPayment,
                tooltip: 'Add Payment',
                backgroundColor: Colors.blue,
                child: const Icon(Icons.currency_rupee_rounded, size: 40, color: Colors.black),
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
        backgroundColor: Colors.blue,
        elevation: 6,
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }

  Widget _buildBottomNavigationBar() {
    return BottomAppBar(
      shape: CircularNotchedRectangle(),
      notchMargin: 8,
      color: Colors.lightBlue,
      child: Container(
        height: 60,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _buildOutlinedIconButton(Icons.home_outlined, "Home", 0),
            _buildOutlinedIconButton(Icons.feedback, "Complaint", 1),
            SizedBox(width: 40),
            _buildOutlinedIconButton(Icons.payment_outlined, "Payment", 2),
            _buildOutlinedIconButton(Icons.notifications_outlined, "Notifications", 3),
          ],
        ),
      ),
    );
  }

  Widget _buildOutlinedIconButton(IconData icon, String label, int index) {
    return IconButton(
      icon: Icon(icon, color: _selectedIndex == index ? Colors.black87 : Colors.white),
      onPressed: () => _onItemTapped(index),
      tooltip: label,
    );
  }
}

class PaymentCard extends StatelessWidget {
  final String date;
  final String amount;

  const PaymentCard({
    Key? key,
    required this.date,
    required this.amount,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 6,
      margin: const EdgeInsets.all(0),  // No margin to fill the full width
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),  // Slightly more rounded corners
      ),
      color: Color(0xFFFFF0F1),  // Light rose color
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
                  "               Date                             :          ",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Colors.black54,
                  ),
                ),
                Text(
                  date,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.black38,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            // Payment amount
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Amount Paid          :",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.black54,
                  ),
                ),
                Text(
                  '\$ ${amount}',
                  style: const TextStyle(
                    fontSize: 28,
                    color: Colors.black54,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}



// import 'dart:convert';
// import 'package:digipass/Paymentprocess.dart';
// import 'package:digipass/QR.dart';
// import 'package:digipass/home.dart';
// import 'package:digipass/sstudsendcomplaint.dart';
// import 'package:digipass/viewnotification.dart';
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:shared_preferences/shared_preferences.dart';
// void main() {
//   runApp(const ViewPaymentApp());
// }
//
// class ViewPaymentApp extends StatelessWidget {
//   const ViewPaymentApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'View Payments',
//       theme: ThemeData(
//         primarySwatch: Colors.deepOrange,
//       ),
//       home: const ViewPaymentPage(title: 'Payments'),
//     );
//   }
// }
//
// class ViewPaymentPage extends StatefulWidget {
//   const ViewPaymentPage({super.key, required this.title});
//   final String title;
//
//   @override
//   State<ViewPaymentPage> createState() => _ViewPaymentPageState();
// }
//
// class _ViewPaymentPageState extends State<ViewPaymentPage> {
//   List<String> paymentIds = [];
//   List<String> paymentDates = [];
//   List<String> paymentAmounts = [];
//   bool isLoading = true;
//   int _selectedIndex = 2; // Default to Payment tab
//
//   @override
//   void initState() {
//     super.initState();
//     fetchPayments();
//   }
//
//   Future<void> fetchPayments() async {
//     List<String> ids = [];
//     List<String> dates = [];
//     List<String> amounts = [];
//
//     try {
//       final pref = await SharedPreferences.getInstance();
//       String? ip = pref.getString("url");
//
//       if (ip != null && ip.isNotEmpty) {
//         String url = "$ip/student_view_payments";
//
//         var response = await http.post(Uri.parse(url), body: {});
//
//         if (response.statusCode == 200) {
//           var jsonData = json.decode(response.body);
//
//           if (jsonData['task'] == 'ok') {
//             var payments = jsonData['data'];
//             for (var payment in payments) {
//               ids.add(payment['id'].toString());
//               dates.add(payment['date'].toString());
//               amounts.add(payment['amount'].toString());
//             }
//
//             setState(() {
//               paymentIds = ids;
//               paymentDates = dates;
//               paymentAmounts = amounts;
//               isLoading = false;
//             });
//           } else {
//             throw Exception('Error fetching payments');
//           }
//         } else {
//           throw Exception('Server Error: ${response.statusCode}');
//         }
//       } else {
//         throw Exception('URL is null or empty');
//       }
//     } catch (e) {
//       print("Error fetching payments: $e");
//       setState(() {
//         isLoading = false;
//       });
//     }
//   }
//
//   void _onItemTapped(int index) {
//     setState(() {
//       _selectedIndex = index;
//     });
//
//     switch (index) {
//       case 0:
//         Navigator.push(
//           context,
//           MaterialPageRoute(builder: (context) => UserHome()),
//         );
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
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFFDF6E3),
//       appBar: AppBar(
//         title: const Text(
//           "Payments",
//           style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
//         ),
//         backgroundColor: const Color(0xFF2E4057),
//         centerTitle: true,
//       ),
//       body: isLoading
//           ? const Center(child: CircularProgressIndicator())
//           : paymentIds.isEmpty
//           ? const Center(child: Text('No payments available'))
//           : ListView.builder(
//         itemCount: paymentIds.length,
//         padding: const EdgeInsets.all(16.0),
//         itemBuilder: (BuildContext context, int index) {
//           return PaymentCard(
//             date: paymentDates[index],
//             amount: paymentAmounts[index],
//           );
//         },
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
//             size: 20,
//           ),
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
//               width: 6,
//               height: 6,
//               decoration: const BoxDecoration(
//                 color: Color(0xFFC27D2D),
//                 shape: BoxShape.circle,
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
// }
//
// class PaymentCard extends StatelessWidget {
//   final String date;
//   final String amount;
//
//   const PaymentCard({
//     Key? key,
//     required this.date,
//     required this.amount,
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
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 const Text(
//                   "Amount:",
//                   style: TextStyle(
//                     fontSize: 16,
//                     fontWeight: FontWeight.bold,
//                     color: Colors.black54,
//                   ),
//                 ),
//                 Text(
//                   "\$$amount",
//                   style: const TextStyle(
//                     fontSize: 16,
//                     color: Colors.black87,
//                   ),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
//

