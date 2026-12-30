// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
//
// class SendComplaint extends StatefulWidget {
//   const SendComplaint({super.key});
//
//   @override
//   State<SendComplaint> createState() => _SendComplaintState();
// }
//
// class _SendComplaintState extends State<SendComplaint> {
//   final TextEditingController comController = TextEditingController();
//   String? reply; // Variable to hold the reply from admin
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         title: const Text(
//           "Digi Pass",
//           style: TextStyle(
//             color: Colors.white,
//             fontWeight: FontWeight.bold,
//             fontSize: 24,
//           ),
//         ),
//         backgroundColor: Colors.deepOrange,
//         elevation: 0,
//         centerTitle: true,
//       ),
//       body: SafeArea(
//         child: SingleChildScrollView(
//           child: Padding(
//             padding: const EdgeInsets.all(20.0),
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               crossAxisAlignment: CrossAxisAlignment.center,
//               children: [
//                 const SizedBox(height: 20),
//                 // Header Text
//                 const Text(
//                   "Submit Your Complaint",
//                   style: TextStyle(
//                     fontSize: 28,
//                     fontWeight: FontWeight.bold,
//                     color: Colors.deepOrange,
//                   ),
//                 ),
//                 const SizedBox(height: 10),
//                 const Text(
//                   "We value your feedback. Please share your complaint and we will address it as soon as possible.",
//                   textAlign: TextAlign.center,
//                   style: TextStyle(
//                     fontSize: 16,
//                     color: Colors.black54,
//                   ),
//                 ),
//                 const SizedBox(height: 30),
//                 // Complaint Text Field
//                 TextField(
//                   controller: comController,
//                   maxLines: 5,
//                   decoration: InputDecoration(
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(10.0),
//                     ),
//                     labelText: "Complaint",
//                     hintText: "Describe your issue or feedback",
//                     alignLabelWithHint: true,
//                     filled: true,
//                     fillColor: Colors.grey[200],
//                   ),
//                 ),
//                 const SizedBox(height: 30),
//                 // Submit Button
//                 ElevatedButton.icon(
//                   onPressed: () async {
//                     String complaint = comController.text.trim();
//                     final sh = await SharedPreferences.getInstance();
//                     var url = sh.getString("url").toString();
//
//                     var response = await http.post(
//                       Uri.parse(url + "staff_send_complaint"),
//                       body: {
//                         'complaint': complaint,
//                         "lid": sh.getString("lid").toString(),
//                       },
//                     );
//
//                     var jsonData = json.decode(response.body);
//                     String status = jsonData['task'].toString();
//
//                     if (status == "ok") {
//                       // Assume the admin's reply is fetched immediately after submission
//                       fetchAdminReply(url, sh.getString("lid").toString());
//                       ScaffoldMessenger.of(context).showSnackBar(
//                         const SnackBar(
//                           content: Text('Complaint sent successfully!'),
//                           backgroundColor: Colors.green,
//                         ),
//                       );
//                     } else {
//                       ScaffoldMessenger.of(context).showSnackBar(
//                         const SnackBar(
//                           content: Text('Error sending complaint.'),
//                           backgroundColor: Colors.red,
//                         ),
//                       );
//                     }
//                   },
//                   icon: const Icon(Icons.send_rounded),
//                   label: const Text(
//                     "Submit Complaint",
//                     style: TextStyle(fontSize: 18),
//                   ),
//                   style: ElevatedButton.styleFrom(
//                     primary: Colors.deepOrange, // Button color
//                     onPrimary: Colors.white, // Text color
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(10),
//                     ),
//                     padding: const EdgeInsets.symmetric(
//                       vertical: 16,
//                       horizontal: 24,
//                     ),
//                   ),
//                 ),
//                 const SizedBox(height: 20),
//                 // Reply Section
//                 if (reply != null)
//                   Card(
//                     elevation: 4,
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(10),
//                     ),
//                     margin: const EdgeInsets.only(top: 20),
//                     child: Padding(
//                       padding: const EdgeInsets.all(16.0),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           const Text(
//                             "Admin Reply",
//                             style: TextStyle(
//                               fontSize: 20,
//                               fontWeight: FontWeight.bold,
//                               color: Colors.deepOrange,
//                             ),
//                           ),
//                           const SizedBox(height: 10),
//                           Text(
//                             reply!,
//                             style: const TextStyle(
//                               fontSize: 16,
//                               color: Colors.black54,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
//   Future<void> fetchAdminReply(String url, String lid) async {
//     // Fetch admin reply logic here
//     try {
//       // Make an API call to get the admin reply
//       var response = await http.post(
//         Uri.parse(url + "staff_view_reply"), // Endpoint to fetch admin replies
//         body: {
//           'lid': lid, // Assuming 'lid' is used to fetch the corresponding reply
//         },
//       );
//
//       var jsonData = json.decode(response.body);
//       String status = jsonData['status'].toString();
//
//       if (status == "ok") {
//         setState(() {
//           reply = jsonData['reply']; // Assuming 'reply' contains the reply text from admin
//         });
//       } else {
//         setState(() {
//           reply = "No reply available."; // Handle case where no reply is found
//         });
//       }
//     } catch (e) {
//       setState(() {
//         reply = "Error fetching reply."; // Handle error case
//       });
//     }
//   }
// }

//
// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
//
// class stud_complaint extends StatefulWidget {
//   const stud_complaint({Key? key}) : super(key: key);
//
//   @override
//   State<stud_complaint> createState() => _stud_complaintState();
// }
//
// class _stud_complaintState extends State<stud_complaint> {
//   List<Map<String, String>> complaints = []; // Holds the list of complaints and replies
//   List<String> compaintIds = [];
//   List<String> complaintDates = [];
//   List<String> complaintComplaint = [];
//   List<String> complaintreply = [];
//   bool isLoading = true;
//   @override
//   void initState() {
//     super.initState();
//     loadComplaints(); // Load complaints when screen opens
//   }
//
//   Future<void> loadComplaints() async {
//     List<String>ids1 = [];
//     List<String> dates1 = [];
//     List<String> complaints1 = [];
//     List<String> reply1 = [];
//
//     final sh = await SharedPreferences.getInstance();
//     var url = sh.getString("url").toString();
//     // var lid = sh.getString("lid").toString();
//
//     try {
//       // Fetch complaints and replies from the server
//       var response = await http.post(
//         Uri.parse(url + "staff_view_complaints"), // Endpoint for all complaints
//         body: {
//           "lid": sh.getString("lid").toString(),
//         },
//       );
//
//       var jsonData = json.decode(response.body);
//       if (jsonData['status'] == "ok") {
//
//         Fluttertoast.showToast(msg: "enter..........");
//         var notifications = jsonData['data'];
//         for (var com in notifications) {
//           ids1.add(com['id'].toString());
//           dates1.add(com['date'].toString());
//           complaints1.add(com['complaint'].toString());
//           reply1.add(com['reply'].toString());
//         }
//
//         setState(() {
//           compaintIds = ids1;
//           complaintComplaint = complaints1;
//           complaintreply = reply1;
//           complaintDates = dates1;
//           isLoading = false;
//         });
//
//
//
//         // setState(() {
//         //   complaints = List<Map<String, String>>.from(jsonData['data'].map((item) => {
//         //     'complaint': item['complaint'] ?? 'No complaint',
//         //     'reply': item['reply'] ?? 'No reply yet',
//         //     'date': item['date'].toString() ?? 'N/A'
//         //   }));
//         // });
//       } else {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(
//             content: Text('No complaints found.'),
//             backgroundColor: Colors.red,
//           ),
//         );
//       }
//     } catch (e) {
//       Fluttertoast.showToast(msg: "msg"+e.toString());
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(
//           content: Text('Error fetching complaints.'),
//           backgroundColor: Colors.red,
//         ),
//       );
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text(
//           "         Complaints",
//           style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
//         ),
//         backgroundColor: Colors.blue,
//       ),
//       body: SafeArea(
//         child: Padding(
//           padding: const EdgeInsets.all(16.0),
//           child: Column(
//             children: [
//               Expanded(
//                 child: complaintComplaint.isEmpty
//                     ? const Center(child: Text("No complaints available."))
//                     : ListView.builder(
//                   itemCount: complaintComplaint.length,
//                   itemBuilder: (context, index) {
//                     // final complaint = complaints[index];
//                     return Card(
//                       elevation: 4,
//                       margin: const EdgeInsets.symmetric(vertical: 8),
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(10),
//                       ),
//                       child: Padding(
//                         padding: const EdgeInsets.all(16.0),
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Text(
//                               "Complaint: ${complaintComplaint[index]}",
//                               style: const TextStyle(
//                                 fontSize: 16,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             ),
//                             const SizedBox(height: 8),
//                             Text(
//                               "Reply: ${complaintreply[index] ?? "No reply yet"}",
//                               style: const TextStyle(
//                                 fontSize: 16,
//                                 color: Colors.black54,
//                               ),
//                             ),
//                             const SizedBox(height: 8),
//                             Text(
//                               "Date: ${complaintDates[index]}",
//                               style: const TextStyle(
//                                 fontSize: 14,
//                                 color: Colors.grey,
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     );
//                   },
//                 ),
//               ),
//               ElevatedButton.icon(
//                 onPressed: () {
//                   Navigator.of(context).push(
//                     MaterialPageRoute(builder: (context) => const Newstud_complaint()),
//                   );
//                 },
//                 icon: const Icon(Icons.add),
//                 label: const Text("Submit New Complaint"),
//                 style: ElevatedButton.styleFrom(
//                   primary: Colors.red,
//                   padding: const EdgeInsets.symmetric(vertical: 26, horizontal: 54),
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(10),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
//
// class Newstud_complaint extends StatefulWidget {
//   const Newstud_complaint({Key? key}) : super(key: key);
//
//   @override
//   State<Newstud_complaint> createState() => _Newstud_complaintState();
// }
//
// class _Newstud_complaintState extends State<Newstud_complaint> {
//   final TextEditingController comController = TextEditingController();
//
//   Future<void> sendComplaint() async {
//     String complaint = comController.text.trim();
//     final sh = await SharedPreferences.getInstance();
//     var url = sh.getString("url").toString();
//
//     try {
//       var response = await http.post(
//         Uri.parse(url + "stud_send_complaint"),
//         body: {
//           'complaint': complaint,
//           "lid": sh.getString("lid").toString(),
//         },
//       );
//
//       var jsonData = json.decode(response.body);
//       if (jsonData['task'] == "ok") {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(
//             content: Text('Complaint sent successfully!'),
//             backgroundColor: Colors.green,
//           ),
//         );
//         Navigator.push(context,
//             MaterialPageRoute(
//                 builder: (context) => stud_complaint()));
//
//         // Navigator.of(context).pop(); // Return to the previous screen
//       } else {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(
//             content: Text('Error sending complaint.'),
//             backgroundColor: Colors.red,
//           ),
//         );
//       }
//     } catch (e) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(
//           content: Text('Error sending complaint.'),
//           backgroundColor: Colors.red,
//         ),
//       );
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("New Complaint"),
//         backgroundColor: Colors.blue,
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(20.0),
//         child: Column(
//           children: [
//             TextField(
//               controller: comController,
//               maxLines: 5,
//               decoration: InputDecoration(
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(10.0),
//                 ),
//                 labelText: "Complaint",
//                 hintText: "Describe your issue or feedback",
//                 filled: true,
//                 fillColor: Colors.grey[200],
//               ),
//             ),
//             const SizedBox(height: 20),
//             ElevatedButton(
//               onPressed: sendComplaint,
//               child: const Text("Submit"),
//               style: ElevatedButton.styleFrom(
//                 primary: Colors.deepOrange,
//                 padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }


// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
//
// class stud_complaint extends StatefulWidget {
//   const stud_complaint({Key? key}) : super(key: key);
//
//   @override
//   State<stud_complaint> createState() => _stud_complaintState();
// }
//
// class _stud_complaintState extends State<stud_complaint> {
//   List<Map<String, String>> complaints = [];
//   List<String> compaintIds = [];
//   List<String> complaintDates = [];
//   List<String> complaintComplaint = [];
//   List<String> complaintreply = [];
//   bool isLoading = true;
//
//   @override
//   void initState() {
//     super.initState();
//     loadComplaints(); // Load complaints when screen opens
//   }
//
//   Future<void> loadComplaints() async {
//     List<String> ids1 = [];
//     List<String> dates1 = [];
//     List<String> complaints1 = [];
//     List<String> reply1 = [];
//
//     final sh = await SharedPreferences.getInstance();
//     var url = sh.getString("url").toString();
//
//     try {
//       var response = await http.post(
//         Uri.parse(url + "staff_view_complaints"),
//         body: {
//           "lid": sh.getString("lid").toString(),
//         },
//       );
//
//       var jsonData = json.decode(response.body);
//       if (jsonData['status'] == "ok") {
//         var notifications = jsonData['data'];
//         for (var com in notifications) {
//           ids1.add(com['id'].toString());
//           dates1.add(com['date'].toString());
//           complaints1.add(com['complaint'].toString());
//           reply1.add(com['reply'].toString());
//         }
//
//         setState(() {
//           compaintIds = ids1;
//           complaintComplaint = complaints1;
//           complaintreply = reply1;
//           complaintDates = dates1;
//           isLoading = false;
//         });
//       } else {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(
//             content: Text('No complaints found.'),
//             backgroundColor: Colors.red,
//           ),
//         );
//       }
//     } catch (e) {
//       Fluttertoast.showToast(msg: "msg" + e.toString());
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(
//           content: Text('Error fetching complaints.'),
//           backgroundColor: Colors.red,
//         ),
//       );
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text(
//           "         Complaints",
//           style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
//         ),
//         backgroundColor: Colors.blue,
//       ),
//       body: SafeArea(
//         child: Stack(
//           children: [
//             Padding(
//               padding: const EdgeInsets.all(16.0),
//               child: Column(
//                 children: [
//                   Expanded(
//                     child: complaintComplaint.isEmpty
//                         ? const Center(child: Text("No complaints available."))
//                         : ListView.builder(
//                       itemCount: complaintComplaint.length,
//                       itemBuilder: (context, index) {
//                         return Card(
//                           elevation: 4,
//                           margin: const EdgeInsets.symmetric(vertical: 8),
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(10),
//                           ),
//                           child: Padding(
//                             padding: const EdgeInsets.all(16.0),
//                             child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 Text(
//                                   "Complaint: ${complaintComplaint[index]}",
//                                   style: const TextStyle(
//                                     fontSize: 16,
//                                     fontWeight: FontWeight.bold,
//                                   ),
//                                 ),
//                                 const SizedBox(height: 8),
//                                 Text(
//                                   "Reply: ${complaintreply[index] ?? "No reply yet"}",
//                                   style: const TextStyle(
//                                     fontSize: 16,
//                                     color: Colors.black54,
//                                   ),
//                                 ),
//                                 const SizedBox(height: 8),
//                                 Text(
//                                   "Date: ${complaintDates[index]}",
//                                   style: const TextStyle(
//                                     fontSize: 14,
//                                     color: Colors.grey,
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                         );
//                       },
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             // Sticky Button
//             Positioned(
//               bottom: 20,
//               right: 20,
//               child: GestureDetector(
//                 onTap: () {
//                   Navigator.of(context).push(
//                     MaterialPageRoute(builder: (context) => const Newstud_complaint()),
//                   );
//                 },
//                 child: Container(
//                   height: 60,
//                   width: 60,
//                   decoration: BoxDecoration(
//                     shape: BoxShape.circle,
//                     gradient: const LinearGradient(
//                       colors: [Colors.blue, Colors.purple],
//                       begin: Alignment.topLeft,
//                       end: Alignment.bottomRight,
//                     ),
//                     boxShadow: [
//                       BoxShadow(
//                         color: Colors.black.withOpacity(0.2),
//                         blurRadius: 10,
//                         spreadRadius: 2,
//                       ),
//                     ],
//                   ),
//                   child: const Icon(
//                     Icons.add,
//                     color: Colors.white,
//                     size: 30,
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
// class Newstud_complaint extends StatefulWidget {
//   const Newstud_complaint({Key? key}) : super(key: key);
//
//   @override
//   State<Newstud_complaint> createState() => _Newstud_complaintState();
// }
//
// class _Newstud_complaintState extends State<Newstud_complaint> {
//   final TextEditingController comController = TextEditingController();
//
//   Future<void> sendComplaint() async {
//     String complaint = comController.text.trim();
//     final sh = await SharedPreferences.getInstance();
//     var url = sh.getString("url").toString();
//
//     try {
//       var response = await http.post(
//         Uri.parse(url + "stud_send_complaint"),
//         body: {
//           'complaint': complaint,
//           "lid": sh.getString("lid").toString(),
//         },
//       );
//
//       var jsonData = json.decode(response.body);
//       if (jsonData['task'] == "ok") {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(
//             content: Text('Complaint sent successfully!'),
//             backgroundColor: Colors.green,
//           ),
//         );
//         Navigator.push(
//             context, MaterialPageRoute(builder: (context) => const stud_complaint()));
//       } else {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(
//             content: Text('Error sending complaint.'),
//             backgroundColor: Colors.red,
//           ),
//         );
//       }
//     } catch (e) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(
//           content: Text('Error sending complaint.'),
//           backgroundColor: Colors.red,
//         ),
//       );
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("New Complaint"),
//         backgroundColor: Colors.blue,
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(20.0),
//         child: Column(
//           children: [
//             TextField(
//               controller: comController,
//               maxLines: 5,
//               decoration: InputDecoration(
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(10.0),
//                 ),
//                 labelText: "Complaint",
//                 hintText: "Describe your issue or feedback",
//                 filled: true,
//                 fillColor: Colors.grey[200],
//               ),
//             ),
//             const SizedBox(height: 20),
//             ElevatedButton(
//               onPressed: sendComplaint,
//               child: const Text("Submit"),
//               style: ElevatedButton.styleFrom(
//                 primary: Colors.deepOrange,
//                 padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

//
// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
//
// class stud_complaint extends StatefulWidget {
//   const stud_complaint({Key? key}) : super(key: key);
//
//   @override
//   State<stud_complaint> createState() => _stud_complaintState();
// }
//
// class _stud_complaintState extends State<stud_complaint> {
//   List<String> complaintComplaint = [];
//   List<String> complaintDates = [];
//   List<String> complaintreply = [];
//   bool isLoading = true;
//
//   @override
//   void initState() {
//     super.initState();
//     loadComplaints(); // Load complaints when screen opens
//   }
//
//   Future<void> loadComplaints() async {
//     final sh = await SharedPreferences.getInstance();
//     var url = sh.getString("url").toString();
//
//     try {
//       var response = await http.post(
//         Uri.parse(url + "staff_view_complaints"),
//         body: {"lid": sh.getString("lid").toString()},
//       );
//
//       var jsonData = json.decode(response.body);
//       if (jsonData['status'] == "ok") {
//         setState(() {
//           complaintComplaint = List<String>.from(
//               jsonData['data'].map((item) => item['complaint'] ?? 'No complaint'));
//           complaintDates = List<String>.from(
//               jsonData['data'].map((item) => item['date'] ?? 'N/A'));
//           complaintreply = List<String>.from(
//               jsonData['data'].map((item) => item['reply'] ?? 'No reply yet'));
//           isLoading = false;
//         });
//       } else {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text('No complaints found.'), backgroundColor: Colors.red),
//         );
//       }
//     } catch (e) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text('Error fetching complaints.'), backgroundColor: Colors.red),
//       );
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Complaints", style: TextStyle(fontWeight: FontWeight.bold)),
//         backgroundColor: Colors.blue,
//       ),
//       body: SafeArea(
//         child: Stack(
//           children: [
//             // Main complaint list
//             Padding(
//               padding: const EdgeInsets.all(16.0),
//               child: Column(
//                 children: [
//                   Expanded(
//                     child: complaintComplaint.isEmpty
//                         ? const Center(child: Text("No complaints available."))
//                         : ListView.builder(
//                       itemCount: complaintComplaint.length,
//                       itemBuilder: (context, index) {
//                         return Card(
//                           elevation: 10,
//                           margin: const EdgeInsets.symmetric(vertical: 8),
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(10),
//                           ),
//                           child: Padding(
//                             padding: const EdgeInsets.all(16.0),
//                             child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 Text(
//                                   "Complaint: ${complaintComplaint[index]}",
//                                   style: const TextStyle(
//                                     fontSize: 16,
//                                     fontWeight: FontWeight.bold,
//                                   ),
//                                 ),
//                                 const SizedBox(height: 8),
//                                 Text(
//                                   "Reply: ${complaintreply[index]}",
//                                   style: const TextStyle(
//                                     fontSize: 16,
//                                     color: Colors.black54,
//                                   ),
//                                 ),
//                                 const SizedBox(height: 8),
//                                 Text(
//                                   "Date: ${complaintDates[index]}",
//                                   style: const TextStyle(
//                                     fontSize: 14,
//                                     color: Colors.grey,
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                         );
//                       },
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             // Sticky send complaint button
//             Positioned(
//               bottom: 40,
//               right: 10,
//               child: GestureDetector(
//                 onTap: () {
//                   Navigator.of(context).push(
//                     MaterialPageRoute(builder: (context) => const Newstud_complaint()),
//                   );
//                 },
//                 child: Container(
//                   decoration: BoxDecoration(
//                     border: Border.all(color: Colors.red, width: 5),
//                     borderRadius: BorderRadius.circular(30),
//                     color: Colors.white,
//                   ),
//                   padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//                   child: Row(
//                     mainAxisSize: MainAxisSize.min,
//                     children: const [
//                       Icon(Icons.send_to_mobile_rounded, color: Colors.blue, size: 44),
//                       SizedBox(width: 5),
//                       Text(
//                         "SEND COMPLAINT",
//                         style: TextStyle(
//                           color: Colors.red,
//                           fontSize: 20,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
// class Newstud_complaint extends StatefulWidget {
//   const Newstud_complaint({Key? key}) : super(key: key);
//
//   @override
//   State<Newstud_complaint> createState() => _Newstud_complaintState();
// }
//
// class _Newstud_complaintState extends State<Newstud_complaint> {
//   final TextEditingController comController = TextEditingController();
//
//   Future<void> sendComplaint() async {
//     String complaint = comController.text.trim();
//     final sh = await SharedPreferences.getInstance();
//     var url = sh.getString("url").toString();
//
//     try {
//       var response = await http.post(
//         Uri.parse(url + "stud_send_complaint"),
//         body: {
//           'complaint': complaint,
//           "lid": sh.getString("lid").toString(),
//         },
//       );
//
//       var jsonData = json.decode(response.body);
//       if (jsonData['task'] == "ok") {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(
//             content: Text('Complaint sent successfully!'),
//             backgroundColor: Colors.green,
//           ),
//         );
//         Navigator.of(context).pop();
//       } else {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text('Error sending complaint.'), backgroundColor: Colors.red),
//         );
//       }
//     } catch (e) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text('Error sending complaint.'), backgroundColor: Colors.red),
//       );
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text(""),
//         backgroundColor: Colors.blue,
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(20.0),
//         child: Column(
//           children: [
//             TextField(
//               controller: comController,
//               maxLines: 15,
//               decoration: InputDecoration(
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(10.0),
//                 ),
//                 labelText: "    Send   Your   Complaint   Here ..............",
//                 hintText: "Describe your issue or feedback",
//                 filled: true,
//                 fillColor: Colors.grey[200],
//               ),
//             ),
//             const SizedBox(height: 20),
//             ElevatedButton(
//               onPressed: sendComplaint,
//               child: const Text("Send"),
//               style: ElevatedButton.styleFrom(
//                 primary: Colors.deepOrange,
//                 padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
//

// import 'dart:convert';
// import 'package:digipass/home.dart';
// import 'package:digipass/payment.dart';
// import 'package:digipass/viewnotification.dart';
// import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
// import 'QrScan.dart';
// import 'QR.dart';
//
// class stud_complaint extends StatefulWidget {
//   const stud_complaint({Key? key}) : super(key: key);
//
//   @override
//   State<stud_complaint> createState() => _stud_complaintState();
// }
//
// class _stud_complaintState extends State<stud_complaint> {
//   List<String> complaintComplaint = [];
//   List<String> complaintDates = [];
//   List<String> complaintreply = [];
//   bool isLoading = true;
//   int _selectedIndex = 1;
//
//   @override
//   void initState() {
//     super.initState();
//     loadComplaints(); // Load complaints when screen opens
//   }
//
//   Future<void> loadComplaints() async {
//     final sh = await SharedPreferences.getInstance();
//     var url = sh.getString("url").toString();
//
//     try {
//       var response = await http.post(
//         Uri.parse(url + "staff_view_complaints"),
//         body: {"lid": sh.getString("lid").toString()},
//       );
//
//       var jsonData = json.decode(response.body);
//       if (jsonData['status'] == "ok") {
//         setState(() {
//           complaintComplaint = List<String>.from(
//               jsonData['data'].map((item) => item['complaint'] ?? 'No complaint'));
//           complaintDates = List<String>.from(
//               jsonData['data'].map((item) => item['date'] ?? 'N/A'));
//           complaintreply = List<String>.from(
//               jsonData['data'].map((item) => item['reply'] ?? 'No reply yet'));
//           isLoading = false;
//         });
//       } else {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text('No complaints found.'), backgroundColor: Colors.red),
//         );
//       }
//     } catch (e) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text('Error fetching complaints.'), backgroundColor: Colors.red),
//       );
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
//           MaterialPageRoute(builder: (context) => const UserHome()),
//         );
//         break;
//       case 1:
//       // Already on the complaints page
//         break;
//       case 2:
//         Navigator.push(
//           context,
//           MaterialPageRoute(builder: (context) => const ViewPaymentApp()),
//         );
//         break;
//       case 3:
//         Navigator.push(
//           context,
//           MaterialPageRoute(builder: (context) => const viewnotification()),
//         );
//         break;
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("                Complaints", style: TextStyle(fontWeight: FontWeight.bold)),
//         backgroundColor: Colors.blue,
//       ),
//       body: SafeArea(
//         child: Stack(
//           children: [
//             // Main complaint list
//             Padding(
//               padding: const EdgeInsets.all(16.0),
//               child: Column(
//                 children: [
//                   Expanded(
//                     child: complaintComplaint.isEmpty
//                         ? const Center(child: Text("No complaints available."))
//                         : ListView.builder(
//                       itemCount: complaintComplaint.length,
//                       itemBuilder: (context, index) {
//                         return Card(
//                           elevation: 10,
//                           margin: const EdgeInsets.symmetric(vertical: 8),
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(10),
//                           ),
//                           child: Padding(
//                             padding: const EdgeInsets.all(16.0),
//                             child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 Text(
//                                   "Complaint: ${complaintComplaint[index]}",
//                                   style: const TextStyle(
//                                     fontSize: 16,
//                                     fontWeight: FontWeight.bold,
//                                   ),
//                                 ),
//                                 const SizedBox(height: 8),
//                                 Text(
//                                   "Reply: ${complaintreply[index]}",
//                                   style: const TextStyle(
//                                     fontSize: 16,
//                                     color: Colors.black54,
//                                   ),
//                                 ),
//                                 const SizedBox(height: 8),
//                                 Text(
//                                   "Date: ${complaintDates[index]}",
//                                   style: const TextStyle(
//                                     fontSize: 14,
//                                     color: Colors.grey,
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                         );
//                       },
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             // Sticky send complaint button
//             Positioned(
//               bottom: 40,
//               right: 10,
//               child: GestureDetector(
//                 onTap: () {
//                   Navigator.of(context).push(
//                     MaterialPageRoute(builder: (context) => const Newstud_complaint()),
//                   );
//                 },
//                 child: Container(
//                   decoration: BoxDecoration(
//                     border: Border.all(color: Colors.lightBlue, width: 5),
//                     borderRadius: BorderRadius.circular(10),
//                     color: Colors.blue,
//                   ),
//                   padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//                   child: Row(
//                     mainAxisSize: MainAxisSize.min,
//                     children: const [
//                       Icon(Icons.edit_square, color: Colors.white, size: 34),
//                       SizedBox(width: 5),
//                       Text(
//                         "",
//                         style: TextStyle(
//                           color: Colors.white,
//                           fontSize: 20,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//       bottomNavigationBar: _buildBottomNavigationBar(),
//       floatingActionButton: FloatingActionButton(
//         onPressed: () {
//           Navigator.push(context, MaterialPageRoute(builder: (context) => const QRPage(title: '')));
//         },
//         child: const Icon(Icons.qr_code_scanner, size: 36),
//         backgroundColor: Colors.blue,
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
//       child: Container(
//         height: 60,
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//           children: [
//             _buildOutlinedIconButton(Icons.home_outlined, "Home", 0),
//             _buildOutlinedIconButton(Icons.feedback, "Complaint", 1),
//             const SizedBox(width: 40), // Space for FAB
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
// class Newstud_complaint extends StatefulWidget {
//   const Newstud_complaint({Key? key}) : super(key: key);
//
//   @override
//   State<Newstud_complaint> createState() => _Newstud_complaintState();
// }
//
// class _Newstud_complaintState extends State<Newstud_complaint> {
//   final TextEditingController comController = TextEditingController();
//
//   Future<void> sendComplaint() async {
//     String complaint = comController.text.trim();
//     final sh = await SharedPreferences.getInstance();
//     var url = sh.getString("url").toString();
//
//     try {
//       var response = await http.post(
//         Uri.parse(url + "stud_send_complaint"),
//         body: {
//           'complaint': complaint,
//           "lid": sh.getString("lid").toString(),
//         },
//       );
//
//       var jsonData = json.decode(response.body);
//       if (jsonData['task'] == "ok") {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(
//             content: Text('Complaint sent successfully!'),
//             backgroundColor: Colors.green,
//           ),
//         );
//         Navigator.of(context).pop();
//       } else {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text('Error sending complaint.'), backgroundColor: Colors.red),
//         );
//       }
//     } catch (e) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text('Error sending complaint.'), backgroundColor: Colors.red),
//       );
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text(""),
//         backgroundColor: Colors.blue,
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(20.0),
//         child: Column(
//           children: [
//             TextField(
//               controller: comController,
//               maxLines: 15,
//               decoration: InputDecoration(
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(10.0),
//                 ),
//                 labelText: "    Send   Your   Complaint   Here ..............",
//                 hintText: "Describe your issue or feedback",
//                 filled: true,
//                 fillColor: Colors.grey[200],
//               ),
//             ),
//             const SizedBox(height: 20),
//             ElevatedButton(
//               onPressed: sendComplaint,
//               child: const Text("Send"),
//               style: ElevatedButton.styleFrom(
//                 primary: Colors.deepOrange,
//                 padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
//


// import 'dart:convert';
// import 'package:digipass/home.dart';
// import 'package:digipass/payment.dart';
// import 'package:digipass/viewnotification.dart';
// import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
// import 'QrScan.dart';
// import 'QR.dart';
//
// class stud_complaint extends StatefulWidget {
//   const stud_complaint({Key? key}) : super(key: key);
//
//   @override
//   State<stud_complaint> createState() => _stud_complaintState();
// }
//
// class _stud_complaintState extends State<stud_complaint> {
//   List<String> complaintComplaint = [];
//   List<String> complaintDates = [];
//   List<String> complaintreply = [];
//   bool isLoading = true;
//   int _selectedIndex = 1;
//
//   @override
//   void initState() {
//     super.initState();
//     loadComplaints(); // Load complaints when screen opens
//   }
//
//   Future<void> loadComplaints() async {
//     final sh = await SharedPreferences.getInstance();
//     var url = sh.getString("url").toString();
//
//     try {
//       var response = await http.post(
//         Uri.parse(url + "staff_view_complaints"),
//         body: {"lid": sh.getString("lid").toString()},
//       );
//
//       var jsonData = json.decode(response.body);
//       if (jsonData['status'] == "ok") {
//         setState(() {
//           complaintComplaint = List<String>.from(
//               jsonData['data'].map((item) => item['complaint'] ?? 'No complaint'));
//           complaintDates = List<String>.from(
//               jsonData['data'].map((item) => item['date'] ?? 'N/A'));
//           complaintreply = List<String>.from(
//               jsonData['data'].map((item) => item['reply'] ?? 'No reply yet'));
//           isLoading = false;
//         });
//       } else {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text('No complaints found.'), backgroundColor: Colors.red),
//         );
//       }
//     } catch (e) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text('Error fetching complaints.'), backgroundColor: Colors.red),
//       );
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
//           MaterialPageRoute(builder: (context) => const UserHome()),
//         );
//         break;
//       case 1:
//       // Already on the complaints page
//         break;
//       case 2:
//         Navigator.push(
//           context,
//           MaterialPageRoute(builder: (context) => const ViewPaymentApp()),
//         );
//         break;
//       case 3:
//         Navigator.push(
//           context,
//           MaterialPageRoute(builder: (context) => const viewnotification()),
//         );
//         break;
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFFDF6E3),
//        appBar: AppBar(
//         title: const Text("                Complaints", style: TextStyle(fontWeight: FontWeight.bold)),
//         backgroundColor: const Color(0xFF2E4057),
//         ),
//       body: SafeArea(
//         child: Stack(
//           children: [
//             // Main complaint list
//             Padding(
//               padding: const EdgeInsets.all(16.0),
//               child: Column(
//                 children: [
//                   Expanded(
//                     child: complaintComplaint.isEmpty
//                         ? const Center(child: Text("No complaints available."))
//                         : ListView.builder(
//                       itemCount: complaintComplaint.length,
//                       itemBuilder: (context, index) {
//                         return Card(
//                           elevation: 10,
//                           margin: const EdgeInsets.symmetric(vertical: 8),
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(10),
//                           ),
//                           child: Padding(
//                             padding: const EdgeInsets.all(16.0),
//                             child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 Text(
//                                   "Complaint: ${complaintComplaint[index]}",
//                                   style: const TextStyle(
//                                     fontSize: 16,
//                                     fontWeight: FontWeight.bold,
//                                   ),
//                                 ),
//                                 const SizedBox(height: 8),
//                                 Text(
//                                   "Reply: ${complaintreply[index]}",
//                                   style: const TextStyle(
//                                     fontSize: 16,
//                                     color: Colors.black54,
//                                   ),
//                                 ),
//                                 const SizedBox(height: 8),
//                                 Text(
//                                   "Date: ${complaintDates[index]}",
//                                   style: const TextStyle(
//                                     fontSize: 14,
//                                     color: Colors.grey,
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                         );
//                       },
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             // Sticky send complaint button
//             Positioned(
//               bottom: 40,
//               right: 10,
//               child: GestureDetector(
//                 onTap: () {
//                   Navigator.of(context).push(
//                     MaterialPageRoute(builder: (context) => const Newstud_complaint()),
//                   );
//                 },
//                 child: CircleAvatar(
//                   radius: 40, // This makes the button circular
//                   backgroundColor: Colors.blue,
//                   child: Icon(
//                     Icons.edit_note_rounded,
//                     color: Colors.black87,
//                     size: 45, // Reduced size of the icon
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//       bottomNavigationBar: _buildBottomNavigationBar(),
//       floatingActionButton: FloatingActionButton(
//         onPressed: () {
//           Navigator.push(context, MaterialPageRoute(builder: (context) => const QRPage(title: '')));
//         },
//         child: const Icon(Icons.qr_code_scanner, size: 36),
//         backgroundColor: Colors.blue,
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
//       color: Colors.lightBlue,
//       child: Container(
//         height: 60,
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//           children: [
//             _buildOutlinedIconButton(Icons.home_outlined, "Home", 0),
//             _buildOutlinedIconButton(Icons.feedback_outlined, "Complaint", 1),
//             const SizedBox(width: 40), // Space for FAB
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
// }
//
// class Newstud_complaint extends StatefulWidget {
//   const Newstud_complaint({Key? key}) : super(key: key);
//
//   @override
//   State<Newstud_complaint> createState() => _Newstud_complaintState();
// }
//
// class _Newstud_complaintState extends State<Newstud_complaint> {
//   final TextEditingController comController = TextEditingController();
//
//   Future<void> sendComplaint() async {
//     String complaint = comController.text.trim();
//     final sh = await SharedPreferences.getInstance();
//     var url = sh.getString("url").toString();
//
//     try {
//       var response = await http.post(
//         Uri.parse(url + "stud_send_complaint"),
//         body: {
//           'complaint': complaint,
//           "lid": sh.getString("lid").toString(),
//         },
//       );
//
//       var jsonData = json.decode(response.body);
//       if (jsonData['task'] == "ok") {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(
//             content: Text('Complaint sent successfully!'),
//             backgroundColor: Colors.green,
//           ),
//         );
//         Navigator.of(context).pop();
//       } else {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text('Error sending complaint.'), backgroundColor: Colors.red),
//         );
//       }
//     } catch (e) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text('Error sending complaint.'), backgroundColor: Colors.red),
//       );
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text(""),
//         backgroundColor: Colors.blue,
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(20.0),
//         child: Column(
//           children: [
//             TextField(
//               controller: comController,
//               maxLines: 15,
//               decoration: InputDecoration(
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(10.0),
//                 ),
//                 labelText: "    Send   Your   Complaint   Here ..............",
//                 hintText: "Describe your issue or feedback",
//                 filled: true,
//                 fillColor: Colors.grey[200],
//               ),
//             ),
//             const SizedBox(height: 20),
//             ElevatedButton(
//               onPressed: sendComplaint,
//               child: const Text("Send"),
//               style: ElevatedButton.styleFrom(
//                 primary: Colors.deepOrange,
//                 padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }


import 'dart:convert';
import 'package:digipass/home.dart';
import 'package:digipass/payment.dart';
import 'package:digipass/viewnotification.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'QrScan.dart';
import 'QR.dart';

class stud_complaint extends StatefulWidget {
  const stud_complaint({Key? key}) : super(key: key);

  @override
  State<stud_complaint> createState() => _stud_complaintState();
}

class _stud_complaintState extends State<stud_complaint> {
  List<String> complaintComplaint = [];
  List<String> complaintDates = [];
  List<String> complaintreply = [];
  bool isLoading = true;
  int _selectedIndex = 1;

  @override
  void initState() {
    super.initState();
    loadComplaints(); // Load complaints when screen opens
  }

  Future<void> loadComplaints() async {
    final sh = await SharedPreferences.getInstance();
    var url = sh.getString("url").toString();

    try {
      var response = await http.post(
        Uri.parse(url + "staff_view_complaints"),
        body: {"lid": sh.getString("lid").toString()},
      );

      var jsonData = json.decode(response.body);
      if (jsonData['status'] == "ok") {
        setState(() {
          complaintComplaint = List<String>.from(
              jsonData['data'].map((item) => item['complaint'] ?? 'No complaint'));
          complaintDates = List<String>.from(
              jsonData['data'].map((item) => item['date'] ?? 'N/A'));
          complaintreply = List<String>.from(
              jsonData['data'].map((item) => item['reply'] ?? 'No reply yet'));
          isLoading = false;
        });
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('No complaints found.'), backgroundColor: Colors.red),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Error fetching complaints.'), backgroundColor: Colors.red),
      );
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
          MaterialPageRoute(builder: (context) => const UserHome()),
        );
        break;
      case 1:
      // Already on the complaints page
        break;
      case 2:
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const ViewPaymentApp()),
        );
        break;
      case 3:
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const viewnotification()),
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
          "                Complaints",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF2E4057),
      ),
      body: SafeArea(
        child: Stack(
          children: [
            // Main complaint list
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  Expanded(
                    child: complaintComplaint.isEmpty
                        ? const Center(child: Text("No complaints available."))
                        : ListView.builder(
                      itemCount: complaintComplaint.length,
                      itemBuilder: (context, index) {
                        return Card(
                          elevation: 10,
                          margin: const EdgeInsets.symmetric(vertical: 8),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Complaint: ${complaintComplaint[index]}",
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  "Reply: ${complaintreply[index]}",
                                  style: const TextStyle(
                                    fontSize: 16,
                                    color: Colors.black54,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  "Date: ${complaintDates[index]}",
                                  style: const TextStyle(
                                    fontSize: 14,
                                    color: Colors.grey,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
            // Sticky send complaint button
            Positioned(
              bottom: 40,
              right: 10,
              child: GestureDetector(
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (context) => const Newstud_complaint()),
                  );
                },
                child: CircleAvatar(
                  radius: 40, // This makes the button circular
                  backgroundColor: Colors.blue,
                  child: Icon(
                    Icons.edit_note_rounded,
                    color: Colors.black87,
                    size: 45, // Reduced size of the icon
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNavigationBar(),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
              context, MaterialPageRoute(builder: (context) => const QRPage(title: '')));
        },
        child: const Icon(Icons.qr_code_scanner, size: 36),
        backgroundColor: Colors.blue,
        elevation: 6,
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }

  Widget _buildBottomNavigationBar() {
    return BottomAppBar(
      shape: const CircularNotchedRectangle(),
      notchMargin: 8,
      color: Colors.lightBlue,
      child: Container(
        height: 60,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _buildOutlinedIconButton(Icons.home_outlined, "Home", 0),
            _buildOutlinedIconButton(Icons.feedback_outlined, "Complaint", 1),
            const SizedBox(width: 40), // Space for FAB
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

class Newstud_complaint extends StatefulWidget {
  const Newstud_complaint({Key? key}) : super(key: key);

  @override
  State<Newstud_complaint> createState() => _Newstud_complaintState();
}

class _Newstud_complaintState extends State<Newstud_complaint> {
  final TextEditingController comController = TextEditingController();

  Future<void> sendComplaint() async {
    String complaint = comController.text.trim();
    final sh = await SharedPreferences.getInstance();
    var url = sh.getString("url").toString();

    try {
      var response = await http.post(
        Uri.parse(url + "stud_send_complaint"),
        body: {
          'complaint': complaint,
          "lid": sh.getString("lid").toString(),
        },
      );

      var jsonData = json.decode(response.body);
      if (jsonData['task'] == "ok") {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Complaint sent successfully!'),
            backgroundColor: Colors.green,
          ),
        );
        Navigator.of(context).pop();
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Error sending complaint.'), backgroundColor: Colors.red),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Error sending complaint.'), backgroundColor: Colors.red),
      );
    }
  }

  Future<void> handleRefundRequest() async {
    String complaint = comController.text.trim();
    final sh = await SharedPreferences.getInstance();
    var url = sh.getString("url").toString();

    try {
      var response = await http.post(
        Uri.parse(url + "send_refund_request"),
        body: {

          "lid": sh.getString("lid").toString(),
        },
      );

      var jsonData = json.decode(response.body);
      if (jsonData['task'] == "ok") {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Complaint sent successfully!'),
            backgroundColor: Colors.green,
          ),
        );
        Navigator.of(context).pop();
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Error sending complaint.'), backgroundColor: Colors.red),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Error sending complaint.'), backgroundColor: Colors.red),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(""),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            TextField(
              controller: comController,
              maxLines: 15,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10.0),
                ),
                labelText: "    Send   Your   Complaint   Here ..............",
                hintText: "Describe your issue or feedback",
                filled: true,
                fillColor: Colors.grey[200],
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: sendComplaint,
              child: const Text("Send"),
              style: ElevatedButton.styleFrom(
                primary: Colors.deepOrange,
                padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: handleRefundRequest,
              child: const Text("Refund Request"),
              style: ElevatedButton.styleFrom(
                primary: Colors.blue,
                padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
