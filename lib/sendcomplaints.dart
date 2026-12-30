// import 'dart:convert';
//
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
//                     var response = await http.post(
//                       Uri.parse(url + "student_send_complaint"),
//                       body: {
//                         'complaint': complaint,
//                         "lid": sh.getString("lid").toString(),
//                       },
//                     );
//                     var jsonData = json.decode(response.body);
//                     String status = jsonData['task'].toString();
//
//                     if (status == "ok") {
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
//                 // Optional Illustration or Image
//                 // Image.asset(
//                 //   'assets/complaint_image.png', // Add your own illustration/image here
//                 //   height: 200,
//                 // ),
//
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

class SendComplaint extends StatefulWidget {
  const SendComplaint({super.key});

  @override
  State<SendComplaint> createState() => _SendComplaintState();
}

class _SendComplaintState extends State<SendComplaint> {
  final TextEditingController comController = TextEditingController();
  String? reply; // Variable to hold the reply from admin

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          "Digi Pass",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 24,
          ),
        ),
        backgroundColor: Colors.deepOrange,
        elevation: 0,
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 20),
                // Header Text
                const Text(
                  "Submit Your Complaint",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.deepOrange,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  "We value your feedback. Please share your complaint and we will address it as soon as possible.",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.black54,
                  ),
                ),
                const SizedBox(height: 30),
                // Complaint Text Field
                TextField(
                  controller: comController,
                  maxLines: 5,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                    labelText: "Complaint",
                    hintText: "Describe your issue or feedback",
                    alignLabelWithHint: true,
                    filled: true,
                    fillColor: Colors.grey[200],
                  ),
                ),
                const SizedBox(height: 30),
                // Submit Button
                ElevatedButton.icon(
                  onPressed: () async {
                    String complaint = comController.text.trim();
                    final sh = await SharedPreferences.getInstance();
                    var url = sh.getString("url").toString();

                    var response = await http.post(
                      Uri.parse(url + "student_send_complaint"),
                      body: {
                        'complaint': complaint,
                        "lid": sh.getString("lid").toString(),
                      },
                    );

                    var jsonData = json.decode(response.body);
                    String status = jsonData['task'].toString();

                    if (status == "ok") {
                      // Assume the admin's reply is fetched immediately after submission
                      fetchAdminReply(url, sh.getString("lid").toString());
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Complaint sent successfully!'),
                          backgroundColor: Colors.green,
                        ),
                      );
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Error sending complaint.'),
                          backgroundColor: Colors.red,
                        ),
                      );
                    }
                  },
                  icon: const Icon(Icons.send_rounded),
                  label: const Text(
                    "Submit Complaint",
                    style: TextStyle(fontSize: 18),
                  ),
                  style: ElevatedButton.styleFrom(
                    primary: Colors.deepOrange, // Button color
                    onPrimary: Colors.white, // Text color
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    padding: const EdgeInsets.symmetric(
                      vertical: 16,
                      horizontal: 24,
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                // Reply Section
                if (reply != null)
                  Card(
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    margin: const EdgeInsets.only(top: 20),
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "Admin Reply",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.deepOrange,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            reply!,
                            style: const TextStyle(
                              fontSize: 16,
                              color: Colors.black54,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> fetchAdminReply(String url, String lid) async {
    // Fetch admin reply logic here
    try {
      // Make an API call to get the admin reply
      var response = await http.post(
        Uri.parse(url + "staff_view_reply"), // Endpoint to fetch admin replies
        body: {
          'lid': lid, // Assuming 'lid' is used to fetch the corresponding reply
        },
      );

      var jsonData = json.decode(response.body);
      String status = jsonData['status'].toString();

      if (status == "ok") {
        setState(() {
          reply = jsonData['reply']; // Assuming 'reply' contains the reply text from admin
        });
      } else {
        setState(() {
          reply = "No reply available."; // Handle case where no reply is found
        });
      }
    } catch (e) {
      setState(() {
        reply = "Error fetching reply."; // Handle error case
      });
    }
  }
}

