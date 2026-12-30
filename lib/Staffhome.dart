//
//
// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:http/http.dart' as http;
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:digipass/view%20stud%20demo.dart'; // Import ViewStudentsPage
//
// class Staffhome extends StatefulWidget {
//   const Staffhome({super.key});
//
//   @override
//   State<Staffhome> createState() => _StaffhomeState();
// }
//
// class _StaffhomeState extends State<Staffhome> {
//   List<dynamic> _students = [];
//
//   int _selectedIndex = 0;
//   bool _isLoading = false;
//   String qr = 'qr';
//   String image = 'photo';
//   Map<String, dynamic> studentProfile = {};
//
//   @override
//   void initState() {
//     super.initState();
//     fetchStudents();
//
//   }
//
//
//
//
//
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
//
//
//   void _onItemTapped(int index) {
//     setState(() {
//       _selectedIndex = index;
//     });
//   }
//
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("STAFF"),
//         centerTitle: true,
//         actions: [
//           Padding(
//             padding: const EdgeInsets.only(right: 16.0),
//             child: CircleAvatar(
//               backgroundImage: NetworkImage(
//                 'https://via.placeholder.com/150',
//               ),
//               radius: 20,
//             ),
//           ),
//         ],
//       ),
//       body: _isLoading
//           ? const Center(child: CircularProgressIndicator())
//           : _getBodyContent(),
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
//
//           ListView.builder(
//             itemCount: _students.length,
//             itemBuilder: (context, index) {
//               final student = _students[index];
//               return Card(
//                 elevation: 4,
//                 margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
//                 child: ListTile(
//                   title: Text(student['name']),
//                   subtitle: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text("Batch: ${student['batch']}"),
//                       Text("Department: ${student['department']}"),
//                       Text("Stop: ${student['stop']}"),
//                     ],
//                   ),
//                 ),
//               );
//             },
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
//             MaterialPageRoute(builder: (context) => ViewStudentsPage()), // Navigate to ViewStudentsPage
//           );
//         },
//         child: const Icon(Icons.qr_code_scanner, size: 36),
//         elevation: 4,
//       ),
//       floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
//     );
//   }
//
//   Widget _getBodyContent() {
//     switch (_selectedIndex) {
//       case 0:
//         return _buildContent("View Route");
//       case 1:
//         return _buildContent("View Bus");
//       case 3:
//         return _buildContent("Calendar");
//       case 4:
//         return _buildProfileView();
//       default:
//         return _buildContent("Select an option");
//     }
//   }
//
//   Widget _buildContent(String title) {
//     return Center(
//       child: Text(
//         title,
//         style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
//       ),
//     );
//   }
//
//   Widget _buildProfileView() {
//     return studentProfile.isEmpty
//         ? const Center(child: Text('No profile data available'))
//         : Padding(
//       padding: const EdgeInsets.all(16.0),
//       child: ListView(
//         children: [
//           Image.network(image, height: 200, fit: BoxFit.cover),
//           const SizedBox(height: 20),
//           Image.network(qr, height: 200, fit: BoxFit.cover),
//           ...studentProfile.entries.map((entry) {
//             return ProfileCard(
//               title: entry.key,
//               value: entry.value.toString(),
//             );
//           }).toList(),
//         ],
//       ),
//     );
//   }
// }
//
// class ProfileCard extends StatelessWidget {
//   final String title;
//   final String value;
//
//   const ProfileCard({
//     Key? key,
//     required this.title,
//     required this.value,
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
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             Text(
//               "$title:",
//               style: const TextStyle(
//                 fontSize: 16,
//                 fontWeight: FontWeight.bold,
//                 color: Colors.black54,
//               ),
//             ),
//             Text(
//               value,
//               style: const TextStyle(
//                 fontSize: 16,
//                 color: Colors.deepOrange,
//                 fontWeight: FontWeight.bold,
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
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:digipass/viewstuddemo.dart'; // Import ViewStudentsPage

class Staffhome extends StatefulWidget {
  const Staffhome({super.key});

  @override
  State<Staffhome> createState() => _StaffhomeState();
}

class _StaffhomeState extends State<Staffhome> {
  List<dynamic> _students = [];

  int _selectedIndex = 0;
  bool _isLoading = true;
  String qr = 'qr';
  String image = 'photo';
  Map<String, dynamic> studentProfile = {};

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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("STAFF"),
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: CircleAvatar(
              backgroundImage: NetworkImage(
                'https://via.placeholder.com/150',
              ),
              radius: 20,
            ),
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _getBodyContent(),
      bottomNavigationBar: BottomNavigationBar(
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.map),
            label: 'View Route',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.directions_bus),
            label: 'View Bus',
          ),
          BottomNavigationBarItem(
            icon: SizedBox.shrink(),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_today),
            label: 'Calendar',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.qr_code),
            label: 'Profile',
          ),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        onTap: _onItemTapped,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => ViewStudentsPage()),
          );
        },
        child: const Icon(Icons.qr_code_scanner, size: 36),
        elevation: 4,
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }

  Widget _getBodyContent() {
    switch (_selectedIndex) {
      case 0:
        return _buildContent("View Route");
      case 1:
        return _buildContent("View Bus");
      case 3:
        return _buildContent("Calendar");
      case 4:
        return _buildProfileView();
      default:
        return _buildStudentList();
    }
  }

  Widget _buildContent(String title) {
    return Center(
      child: Text(
        title,
        style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _buildStudentList() {
    if (_students.isEmpty) {
      return const Center(
        child: Text(
          'No students available.',
          style: TextStyle(fontSize: 18, color: Colors.grey),
        ),
      );
    }
    return ListView.builder(
      itemCount: _students.length,
      itemBuilder: (context, index) {
        final student = _students[index];
        return Card(
          elevation: 4,
          margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
          child: ListTile(
            title: Text(student['name']),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Batch: ${student['batch']}"),
                Text("Department: ${student['department']}"),
                Text("Stop: ${student['stop']}"),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildProfileView() {
    return studentProfile.isEmpty
        ? const Center(child: Text('No profile data available'))
        : Padding(
      padding: const EdgeInsets.all(16.0),
      child: ListView(
        children: [
          Image.network(image, height: 200, fit: BoxFit.cover),
          const SizedBox(height: 20),
          Image.network(qr, height: 200, fit: BoxFit.cover),
          ...studentProfile.entries.map((entry) {
            return ProfileCard(
              title: entry.key,
              value: entry.value.toString(),
            );
          }).toList(),
        ],
      ),
    );
  }
}

class ProfileCard extends StatelessWidget {
  final String title;
  final String value;

  const ProfileCard({
    Key? key,
    required this.title,
    required this.value,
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
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "$title:",
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.black54,
              ),
            ),
            Text(
              value,
              style: const TextStyle(
                fontSize: 16,
                color: Colors.deepOrange,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}