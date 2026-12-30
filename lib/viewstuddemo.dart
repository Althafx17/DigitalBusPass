// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:http/http.dart' as http;
// import 'package:shared_preferences/shared_preferences.dart';
//
// import 'QR.dart';
// import 'QrScan.dart';
// import 'login.dart';
//
// class ViewStudentsPage extends StatefulWidget {
//   @override
//   _ViewStudentsPageState createState() => _ViewStudentsPageState();
// }
//
// class _ViewStudentsPageState extends State<ViewStudentsPage> {
//   int _selectedIndex = 0;
//   List<dynamic> _students = [];
//   List<dynamic> _filteredStudents = [];
//   bool _isLoading = true;
//   String _searchQuery = "";
//
//   @override
//   void initState() {
//     super.initState();
//     fetchStudents();
//   }
//
//   Future<void> fetchStudents() async {
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     String? url = prefs.getString('url'); // Backend base URL
//     String? loginId = prefs.getString('lid'); // Staff login ID
//
//     if (url == null || loginId == null) {
//       Fluttertoast.showToast(msg: "Missing login information.");
//       setState(() {
//         _isLoading = false;
//       });
//       return;
//     }
//
//     try {
//       final response = await http.post(
//         Uri.parse(url + "view_students"),
//         body: {'lid': loginId},
//       );
//
//       if (response.statusCode == 200) {
//         final responseData = json.decode(response.body);
//
//         if (responseData['status'] == 'ok') {
//           setState(() {
//             _students = responseData['data'];
//             _filteredStudents = _students; // Initialize filtered list
//           });
//         } else {
//           Fluttertoast.showToast(msg: "No students found.");
//         }
//       } else {
//         Fluttertoast.showToast(msg: "Error: ${response.statusCode}");
//       }
//     } catch (e) {
//       Fluttertoast.showToast(msg: "Failed to fetch data. $e");
//     } finally {
//       setState(() {
//         _isLoading = false;
//       });
//     }
//   }
//
//   void _onItemTapped(int index) {
//     setState(() {
//       _selectedIndex = index;
//     });
//   }
//
//   void _filterStudents(String query) {
//     setState(() {
//       _searchQuery = query.toLowerCase();
//       _filteredStudents = _students.where((student) {
//         final name = student['name'].toString().toLowerCase();
//         final batch = student['batch'].toString().toLowerCase();
//         final department = student['department'].toString().toLowerCase();
//         final stop = student['stop'].toString().toLowerCase();
//
//         return name.contains(_searchQuery) ||
//             batch.contains(_searchQuery) ||
//             department.contains(_searchQuery) ||
//             stop.contains(_searchQuery);
//       }).toList();
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         leading: Padding(
//           padding: const EdgeInsets.all(8.0),
//           child: Image.asset(
//             'assets/app_logo.png', // Replace with your app's logo path
//             fit: BoxFit.contain,
//           ),
//         ),
//         title: const Text("Home"),
//         centerTitle: true,
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.logout),
//             onPressed: () {
//               // Add your logout functionality here
//               showDialog(
//                 context: context,
//                 builder: (context) => AlertDialog(
//                   title: const Text("Logout"),
//                   content: const Text("Are you sure you want to logout?"),
//                   actions: [
//                     TextButton(
//                       onPressed: () {
//                         Navigator.of(context).pop(); // Dismiss the dialog
//                       },
//                       child: const Text("Cancel"),
//                     ),
//                     TextButton(
//                       onPressed: () {
//                         // Perform logout and navigate to the login page
//                         Navigator.push(context, MaterialPageRoute(builder: (context) => login(),));// Dismiss the dialog
//                         // Navigate to the login screen or clear session
//                       },
//                       child: const Text("Logout"),
//                     ),
//                   ],
//                 ),
//               );
//             },
//           ),
//         ],
//       ),
//
//       body: Column(
//         children: [
//           Padding(
//             padding: const EdgeInsets.all(8.0),
//             child: TextField(
//               onChanged: _filterStudents,
//               decoration: InputDecoration(
//                 hintText: 'Search by Name, Batch, Department, or Stop',
//                 prefixIcon: const Icon(Icons.search),
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(10.0),
//                 ),
//               ),
//             ),
//           ),
//           Expanded(
//             child: _isLoading
//                 ? const Center(child: CircularProgressIndicator())
//                 : _filteredStudents.isEmpty
//                 ? const Center(child: Text("No students found."))
//                 : ListView.builder(
//               itemCount: _filteredStudents.length,
//               itemBuilder: (context, index) {
//                 final student = _filteredStudents[index];
//                 return Card(
//                   elevation: 4,
//                   margin: const EdgeInsets.symmetric(
//                       vertical: 8, horizontal: 16),
//                   child: ListTile(
//                     title: Text(student['name']),
//                     subtitle: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text("Batch: ${student['batch']}"),
//                         Text("Department: ${student['department']}"),
//                         Text("Stop: ${student['stop']}"),
//                       ],
//                     ),
//                   ),
//                 );
//               },
//             ),
//           ),
//         ],
//       ),
//       bottomNavigationBar: BottomNavigationBar(
//         items: const [
//           BottomNavigationBarItem(
//             icon: Icon(Icons.map),
//             label: 'View Route',
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.directions_bus),
//             label: 'View Bus',
//           ),
//           BottomNavigationBarItem(
//             icon: SizedBox.shrink(),
//             label: '',
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.calendar_today),
//             label: 'Calendar',
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.qr_code),
//             label: 'Profile',
//           ),
//         ],
//         currentIndex: _selectedIndex,
//         selectedItemColor: Colors.blue,
//         unselectedItemColor: Colors.grey,
//         onTap: _onItemTapped,
//       ),
//       floatingActionButton: FloatingActionButton(
//         onPressed: () {
//           Navigator.push(
//             context,
//             MaterialPageRoute(builder: (context) => QRScannerPage()),
//           );
//         },
//         child: const Icon(Icons.qr_code_scanner, size: 36),
//         elevation: 4,
//       ),
//       floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
//     );
//   }
// }
import 'dart:convert';
import 'package:digipass/request%20view.dart';
import 'package:digipass/staffsendcomplaint.dart';
import 'package:digipass/staffsendnoti.dart';
import 'package:digipass/staffviewnotification.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:digipass/login.dart';


import 'QR.dart';
import 'QrScan.dart';
import 'login.dart';

class ViewStudentsPage extends StatefulWidget {
  @override
  _ViewStudentsPageState createState() => _ViewStudentsPageState();
}

class _ViewStudentsPageState extends State<ViewStudentsPage> {
  int _selectedIndex = 0;
  List<dynamic> _students = [];
  List<dynamic> _filteredStudents = [];
  bool _isLoading = true;
  String _searchQuery = "";

  @override
  void initState() {
    super.initState();
    fetchStudents();
  }

  Future<void> fetchStudents() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? url = prefs.getString('url'); // Backend base URL
    String? loginId = prefs.getString('lid'); // Staff login ID

    if (url == null || loginId == null) {
      Fluttertoast.showToast(msg: "Missing login information.");
      setState(() {
        _isLoading = false;
      });
      return;
    }

    try {
      final response = await http.post(
        Uri.parse(url + "view_students"),
        body: {'lid': loginId},
      );

      if (response.statusCode == 200) {
        final responseData = json.decode(response.body);

        if (responseData['status'] == 'ok') {
          setState(() {
            _students = responseData['data'];
            _filteredStudents = _students; // Initialize filtered list
          });
        } else {
          Fluttertoast.showToast(msg: "No students found.");
        }
      } else {
        Fluttertoast.showToast(msg: "Error: ${response.statusCode}");
      }
    } catch (e) {
      Fluttertoast.showToast(msg: "Failed to fetch data. $e");
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  void _filterStudents(String query) {
    setState(() {
      _searchQuery = query.toLowerCase();
      _filteredStudents = _students.where((student) {
        final name = student['name'].toString().toLowerCase();
        final batch = student['batch'].toString().toLowerCase();
        final department = student['department'].toString().toLowerCase();
        final stop = student['stop'].toString().toLowerCase();

        return name.contains(_searchQuery) ||
            batch.contains(_searchQuery) ||
            department.contains(_searchQuery) ||
            stop.contains(_searchQuery);
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue.shade700,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Image.asset(
            'assets/app_logo.png', // Replace with your app's logo path
            fit: BoxFit.contain,
          ),
        ),
        title: const Text("DIGI-PASS     [ bus staff ]"),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text("Logout"),
                  content: const Text("Are you sure you want to logout?"),
                  actions: [
                    TextButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                      child: const Text("Cancel"),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (context) => login()),
                        );
                      },
                      child: const Text("Logout"),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              onChanged: _filterStudents,
              decoration: InputDecoration(
                hintText: 'Search by Name, Batch, Department, or Stop',
                prefixIcon: const Icon(Icons.search, color: Colors.blue),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20.0),
                ),
              ),
            ),
          ),
          Expanded(
            child: _isLoading
                ? const Center(child: CircularProgressIndicator())
                : _filteredStudents.isEmpty
                ? const Center(child: Text("No students found."))
                : ListView.builder(
              itemCount: _filteredStudents.length,
              itemBuilder: (context, index) {
                final student = _filteredStudents[index];
                return Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  elevation: 4,
                  margin: const EdgeInsets.symmetric(
                      vertical: 8, horizontal: 16),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.blue.shade100,
                      child: const Icon(
                        Icons.person,
                        color: Colors.blue,
                      ),
                    ),
                    title: Text(student['name']),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Batch: ${student['batch']}",
                            style: const TextStyle(
                                color: Colors.black54)),
                        Text("Department: ${student['department']}",
                            style: const TextStyle(
                                color: Colors.black54)),
                        Text("Stop: ${student['stop']}",
                            style: const TextStyle(
                                color: Colors.black54)),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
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
                    icon:Icon(Icons.home_outlined,color: Colors.white),
              onPressed: () {


                 },
               ),
                IconButton(
                  icon:Icon(Icons.send_to_mobile_outlined,color: Colors.white),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => staffsendnotification()),
                    );
                  },
                ),
                IconButton(
                  icon:Icon(Icons.notifications_outlined, color: Colors.white),
                  onPressed: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => Viewstaffnotification()),
                    );
                  },
                ),

                IconButton(
                  icon:Icon(Icons.error_outline, color: Colors.white),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => ComplaintScreen()),
                    );

                  },
                ),
                IconButton(
                  icon:Icon(Icons.fact_check_outlined, color: Colors.white),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Viewrefundrequest()),
                    );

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

