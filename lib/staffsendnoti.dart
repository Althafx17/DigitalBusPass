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


// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
//
// class staffsendnotification extends StatefulWidget {
//   const staffsendnotification({Key? key}) : super(key: key);
//
//   @override
//   State<staffsendnotification> createState() => _staffsendnotificationState();
// }
//
// class _staffsendnotificationState extends State<staffsendnotification> {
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
//           "Complaints & Replies",
//           style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
//         ),
//         backgroundColor: Colors.deepOrange,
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
//                     MaterialPageRoute(builder: (context) => const Newstaffsendnotification()),
//                   );
//                 },
//                 icon: const Icon(Icons.add),
//                 label: const Text("Submit New Complaint"),
//                 style: ElevatedButton.styleFrom(
//                   primary: Colors.deepOrange,
//                   padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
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
// class Newstaffsendnotification extends StatefulWidget {
//   const Newstaffsendnotification({Key? key}) : super(key: key);
//
//   @override
//   State<Newstaffsendnotification> createState() => _NewstaffsendnotificationState();
// }
//
// class _NewstaffsendnotificationState extends State<Newstaffsendnotification> {
//   final TextEditingController comController = TextEditingController();
//
//   Future<void> sendComplaint() async {
//     String complaint = comController.text.trim();
//     final sh = await SharedPreferences.getInstance();
//     var url = sh.getString("url").toString();
//
//     try {
//       var response = await http.post(
//         Uri.parse(url + "staff_send_complaint"),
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
//                 builder: (context) => staffsendnotification()));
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
//         backgroundColor: Colors.deepOrange,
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
// class staffsendnotification extends StatefulWidget {
//   const staffsendnotification({Key? key}) : super(key: key);
//
//   @override
//   State<staffsendnotification> createState() => _staffsendnotificationState();
// }
//
// class _staffsendnotificationState extends State<staffsendnotification> {
//   List<String> complaintIds = [];
//   List<String> complaintDates = [];
//   List<String> complaintComplaint = [];
//   List<String> complaintReply = [];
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
//         Fluttertoast.showToast(msg: "Complaints fetched successfully.");
//         var notifications = jsonData['data'];
//         for (var com in notifications) {
//           ids1.add(com['id'].toString());
//           dates1.add(com['date'].toString());
//           complaints1.add(com['complaint'].toString());
//           reply1.add(com['reply'].toString());
//         }
//
//         setState(() {
//           complaintIds = ids1;
//           complaintComplaint = complaints1;
//           complaintReply = reply1;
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
//       Fluttertoast.showToast(msg: "Error: " + e.toString());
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
//           "Complaints & Replies",
//           style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
//         ),
//         backgroundColor: Colors.deepOrange,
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
//                             // Date in the top between lines
//                             Container(
//                               padding: const EdgeInsets.symmetric(vertical: 8),
//                               decoration: const BoxDecoration(
//                                 border: Border(
//                                   bottom: BorderSide(color: Colors.black26, width: 1),
//                                 ),
//                               ),
//                               child: Text(
//                                 complaintDates[index],
//                                 style: const TextStyle(
//                                   fontSize: 14,
//                                   fontWeight: FontWeight.bold,
//                                   color: Colors.black54,
//                                 ),
//                               ),
//                             ),
//                             // Complaint by user
//                             Padding(
//                               padding: const EdgeInsets.only(top: 8.0),
//                               child: Row(
//                                 children: [
//                                   const Text(
//                                     "You: ",
//                                     style: TextStyle(
//                                       fontSize: 16,
//                                       fontWeight: FontWeight.bold,
//                                     ),
//                                   ),
//                                   Expanded(
//                                     child: Text(
//                                       complaintComplaint[index],
//                                       style: const TextStyle(
//                                         fontSize: 16,
//                                         color: Colors.black,
//                                       ),
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                             const SizedBox(height: 10),
//                             // Divider between complaint and reply
//                             const Divider(color: Colors.black26),
//                             // Admin reply aligned to the right
//                             Padding(
//                               padding: const EdgeInsets.only(top: 8.0),
//                               child: Row(
//                                 mainAxisAlignment: MainAxisAlignment.end,
//                                 children: [
//                                   const Text(
//                                     "Admin: ",
//                                     style: TextStyle(
//                                       fontSize: 16,
//                                       fontWeight: FontWeight.bold,
//                                     ),
//                                   ),
//                                   Expanded(
//                                     child: Text(
//                                       complaintReply[index] ?? "No reply yet",
//                                       style: const TextStyle(
//                                         fontSize: 16,
//                                         color: Colors.black54,
//                                       ),
//                                     ),
//                                   ),
//                                 ],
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
//                     MaterialPageRoute(builder: (context) => const Newstaffsendnotification()),
//                   );
//                 },
//                 icon: const Icon(Icons.add),
//                 label: const Text("Submit New Complaint"),
//                 style: ElevatedButton.styleFrom(
//                   primary: Colors.deepOrange,
//                   padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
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
// class Newstaffsendnotification extends StatefulWidget {
//   const Newstaffsendnotification({Key? key}) : super(key: key);
//
//   @override
//   State<Newstaffsendnotification> createState() => _NewstaffsendnotificationState();
// }
//
// class _NewstaffsendnotificationState extends State<Newstaffsendnotification> {
//   final TextEditingController comController = TextEditingController();
//
//   Future<void> sendComplaint() async {
//     String complaint = comController.text.trim();
//     final sh = await SharedPreferences.getInstance();
//     var url = sh.getString("url").toString();
//
//     try {
//       var response = await http.post(
//         Uri.parse(url + "staff_send_complaint"),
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
//           context,
//           MaterialPageRoute(builder: (context) => staffsendnotification()),
//         );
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
//         backgroundColor: Colors.deepOrange,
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


import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

class staffsendnotification extends StatefulWidget {
  const staffsendnotification({Key? key}) : super(key: key);

  @override
  State<staffsendnotification> createState() => _staffsendnotificationState();
}

class _staffsendnotificationState extends State<staffsendnotification> {
  List<String> complaintIds = [];
  List<String> complaintDates = [];
  List<String> complaintComplaint = [];
  List<String> complaintReply = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadComplaints(); // Load complaints when screen opens
  }

  Future<void> loadComplaints() async {
    List<String> ids1 = [];
    List<String> dates1 = [];
    List<String> complaints1 = [];
    List<String> reply1 = [];

    final sh = await SharedPreferences.getInstance();
    var url = sh.getString("url").toString();

    try {
      // Fetch complaints and replies from the server
      var response = await http.post(
        Uri.parse(url + "staff_view_staffnotification"), // Endpoint for all complaints
        body: {
          "lid": sh.getString("lid").toString(),
        },
      );

      var jsonData = json.decode(response.body);
      if (jsonData['status'] == "ok") {
        Fluttertoast.showToast(msg: "Complaints fetched successfully.");
        var notifications = jsonData['data'];
        for (var com in notifications) {
          ids1.add(com['id'].toString());
          dates1.add(com['date'].toString());
          complaints1.add(com['notification'].toString());
          reply1.add(com['notification'].toString());
        }

        setState(() {
          complaintIds = ids1;
          complaintComplaint = complaints1;
          complaintReply = reply1;
          complaintDates = dates1;
          isLoading = false;
        });
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('No complaints found.'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } catch (e) {
      Fluttertoast.showToast(msg: "Error: " + e.toString());
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Error fetching complaints.'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Notification",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
        ),
        backgroundColor: Colors.deepOrange,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Expanded(
                child: complaintComplaint.isEmpty
                    ? const Center(child: Text("No notification sended."))
                    : ListView.builder(
                  itemCount: complaintComplaint.length,
                  itemBuilder: (context, index) {
                    return Card(
                      elevation: 4,
                      margin: const EdgeInsets.symmetric(vertical: 8),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Date in the top between lines
                            Container(
                              padding: const EdgeInsets.symmetric(vertical: 8),
                              decoration: const BoxDecoration(
                                border: Border(
                                  bottom: BorderSide(color: Colors.black26, width: 1),
                                ),
                              ),
                              child: Text(
                                complaintDates[index],
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black54,
                                ),
                              ),
                            ),
                            // Complaint by user
                            Padding(
                              padding: const EdgeInsets.only(top: 8.0),
                              child: Row(
                                children: [
                                  const Text(
                                    " Send Notification: ",
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      complaintComplaint[index],
                                      style: const TextStyle(
                                        fontSize: 16,
                                        color: Colors.black,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 10),
                            // Divider between complaint and reply
                            const Divider(color: Colors.black26),
                            // Admin reply aligned to the right
                            Padding(
                              padding: const EdgeInsets.only(top: 8.0),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  // const Text(
                                  //   "Admin: ",
                                  //   style: TextStyle(
                                  //     fontSize: 16,
                                  //     fontWeight: FontWeight.bold,
                                  //   ),
                                  // ),
                                  // Expanded(
                                  //   child: Text(
                                  //     complaintReply[index] ?? "No reply yet",
                                  //     style: const TextStyle(
                                  //       fontSize: 16,
                                  //       color: Colors.black54,
                                  //     ),
                                  //   ),
                                  // ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              ElevatedButton.icon(
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (context) => const Newstaffsendnotification()),
                  );
                },
                icon: const Icon(Icons.add),
                label: const Text("Submit New notification"),
                style: ElevatedButton.styleFrom(
                  primary: Colors.deepOrange,
                  padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}




class Newstaffsendnotification extends StatefulWidget {
  const Newstaffsendnotification({Key? key}) : super(key: key);

  @override
  State<Newstaffsendnotification> createState() => _NewstaffsendnotificationState();
}

class _NewstaffsendnotificationState extends State<Newstaffsendnotification> {
  final TextEditingController comController = TextEditingController();

  Future<void> sendComplaint() async {
    String complaint = comController.text.trim();
    final sh = await SharedPreferences.getInstance();
    var url = sh.getString("url").toString();

    try {
      var response = await http.post(
        Uri.parse(url + "staff_send_notification"),
        body: {
          'notification': complaint,
          "lid": sh.getString("lid").toString(),
        },
      );

      var jsonData = json.decode(response.body);
      if (jsonData['task'] == "ok") {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('notification sent successfully!'),
            backgroundColor: Colors.green,
          ),
        );
        Navigator.of(context).pop();
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Error sending notification.'), backgroundColor: Colors.red),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Error sending notification.'), backgroundColor: Colors.red),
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
                labelText: "    Send   notification  Here ..............",
                hintText: "..............",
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
          ],
        ),
      ),
    );
  }
}
