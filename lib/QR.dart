//
//
//
//
// import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
// import 'dart:convert';
// import 'home.dart';
//
// void main() {
//   runApp(const MyApp());
// }
//
// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Profile and QR Code Viewer',
//       theme: ThemeData(
//         colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
//         useMaterial3: true,
//       ),
//       home: const QRPage(title: 'View QR and Profile Image'),
//     );
//   }
// }
//
// class QRPage extends StatefulWidget {
//   const QRPage({super.key, required this.title});
//   final String title;
//
//   @override
//   State<QRPage> createState() => _QRPageState();
// }
//
// class _QRPageState extends State<QRPage> {
//   String image = 'photo';
//   String qr = 'qr';
//   bool isLoading = true;
//
//   @override
//   void initState() {
//     super.initState();
//     senddata();
//   }
//
//   Future<void> senddata() async {
//     SharedPreferences sh = await SharedPreferences.getInstance();
//     String url = sh.getString('url') ?? '';
//     String lid = sh.getString('lid') ?? '';
//
//     if (url.isEmpty || lid.isEmpty) {
//       Fluttertoast.showToast(msg: 'Invalid URL or ID');
//       setState(() {
//         isLoading = false;
//       });
//       return;
//     }
//
//     final urls = Uri.parse("$url/student_view_profile");
//     try {
//       final response = await http.post(urls, body: {'lid': lid});
//       if (response.statusCode == 200) {
//         String status = jsonDecode(response.body)['status'];
//         if (status == 'ok') {
//           setState(() {
//             image = (sh.getString('imgurl2') ?? '') + jsonDecode(response.body)['photo'];
//             qr = (sh.getString('imgurl2') ?? '') + jsonDecode(response.body)['qr'];
//             isLoading = false;
//           });
//         } else {
//           Fluttertoast.showToast(msg: 'Not Found');
//           setState(() {
//             isLoading = false;
//           });
//         }
//       } else {
//         Fluttertoast.showToast(msg: 'Network Error');
//         setState(() {
//           isLoading = false;
//         });
//       }
//     } catch (e) {
//       Fluttertoast.showToast(msg: e.toString());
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
//         title: Text("Profile and QR Code"),
//         centerTitle: true,
//         actions: [
//           Padding(
//             padding: const EdgeInsets.only(right: 16.0),
//             child: GestureDetector(
//               onTap: () {
//                 // Navigate to another page
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(builder: (context) => UserProfileNew1(title: '')),
//                 );
//               },
//               child: CircleAvatar(
//                 backgroundImage: NetworkImage(
//                   'https://via.placeholder.com/150', // Replace with your user profile image URL
//                 ),
//                 radius: 20,
//               ),
//             ),
//           ),
//         ],
//       ),
//       backgroundColor: Colors.grey.shade200,
//       body: isLoading
//           ? const Center(child: CircularProgressIndicator())
//           : Column(
//         children: [
//           // Profile Image Container (50% of screen height)
//           Expanded(
//             child: Container(
//               color: Colors.white,
//               child: Center(
//                 child: Image.network(
//                   image,
//                   width: double.infinity,
//                   height: double.infinity,
//                   fit: BoxFit.cover,
//                   errorBuilder: (context, error, stackTrace) =>
//                   const Icon(Icons.image_not_supported, size: 100),
//                 ),
//               ),
//             ),
//           ),
//           // QR Code Container (50% of screen height)
//           Expanded(
//             child: GestureDetector(
//               onTap: () {
//                 showDialog(
//                   context: context,
//                   builder: (context) => Dialog(
//                     child: Container(
//                       padding: const EdgeInsets.all(16.0),
//                       child: Column(
//                         mainAxisSize: MainAxisSize.min,
//                         children: [
//                           Text(
//                             "QR Code",
//                             style: TextStyle(
//                               fontSize: 18,
//                               fontWeight: FontWeight.bold,
//                               color: Colors.deepPurple,
//                             ),
//                           ),
//                           const SizedBox(height: 10),
//                           Image.network(
//                             qr,
//                             height: 250,
//                             width: 250,
//                             fit: BoxFit.cover,
//                             errorBuilder: (context, error, stackTrace) =>
//                             const Icon(Icons.qr_code_rounded, size: 100),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                 );
//               },
//               child: Container(
//                 color: Colors.white,
//                 child: Center(
//                   child: Image.network(
//                     qr,
//                     width: double.infinity,
//                     height: double.infinity,
//                     fit: BoxFit.cover,
//                     errorBuilder: (context, error, stackTrace) =>
//                     const Icon(Icons.qr_code_rounded, size: 100),
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// class UserProfileNew1 extends StatelessWidget {
//   final String title;
//   const UserProfileNew1({super.key, required this.title});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(title),
//       ),
//       body: Center(child: Text("User Profile")),
//     );
//   }
// }
//
// import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
// import 'dart:convert';
// import 'home.dart';
//
// void main() {
//   runApp(const MyApp());
// }
//
// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Profile and QR Code Viewer',
//       theme: ThemeData(
//         colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
//         useMaterial3: true,
//       ),
//       home: const QRPage(title: 'View QR and Profile Image'),
//     );
//   }
// }
//
// class QRPage extends StatefulWidget {
//   const QRPage({super.key, required this.title});
//   final String title;
//
//   @override
//   State<QRPage> createState() => _QRPageState();
// }
//
// class _QRPageState extends State<QRPage> {
//   String image = 'photo';
//   String qr = 'qr';
//   bool isLoading = true;
//
//   @override
//   void initState() {
//     super.initState();
//     senddata();
//   }
//
//   Future<void> senddata() async {
//     SharedPreferences sh = await SharedPreferences.getInstance();
//     String url = sh.getString('url') ?? '';
//     String lid = sh.getString('lid') ?? '';
//
//     if (url.isEmpty || lid.isEmpty) {
//       Fluttertoast.showToast(msg: 'Invalid URL or ID');
//       setState(() {
//         isLoading = false;
//       });
//       return;
//     }
//
//     final urls = Uri.parse("$url/student_view_profile");
//     try {
//       final response = await http.post(urls, body: {'lid': lid});
//       if (response.statusCode == 200) {
//         String status = jsonDecode(response.body)['status'];
//         if (status == 'ok') {
//           setState(() {
//             image = (sh.getString('imgurl2') ?? '') + jsonDecode(response.body)['photo'];
//             qr = (sh.getString('imgurl2') ?? '') + jsonDecode(response.body)['qr'];
//             isLoading = false;
//           });
//         } else {
//           Fluttertoast.showToast(msg: 'Not Found');
//           setState(() {
//             isLoading = false;
//           });
//         }
//       } else {
//         Fluttertoast.showToast(msg: 'Network Error');
//         setState(() {
//           isLoading = false;
//         });
//       }
//     } catch (e) {
//       Fluttertoast.showToast(msg: e.toString());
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
//         title: Text(" "),
//         centerTitle: true,
//         actions: [
//           Padding(
//             padding: const EdgeInsets.only(right: 16.0),
//             child: GestureDetector(
//               onTap: () {
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(builder: (context) => UserProfileNew1(title: '')),
//                 );
//               },
//               child: CircleAvatar(
//                 backgroundImage: NetworkImage(
//                   'https://via.placeholder.com/150',
//                 ),
//                 radius: 20,
//               ),
//             ),
//           ),
//         ],
//       ),
//       backgroundColor: Colors.grey.shade200,
//       body: isLoading
//           ? const Center(child: CircularProgressIndicator())
//           : Column(
//         children: [
//           // Profile Image Container (50% of screen height)
//           Expanded(
//             child: Container(
//               color: Colors.white,
//               child: Center(
//                 child: ClipRRect(
//                   borderRadius: BorderRadius.circular(20), // Set the border radius
//                   child: Image.network(
//                     image,
//                     width: 250, // Increased width
//                     height: 250, // Increased height
//                     fit: BoxFit.cover,
//                     errorBuilder: (context, error, stackTrace) =>
//                     const Icon(Icons.image_not_supported, size: 100),
//                   ),
//                 ),
//               ),
//             ),
//           ),
//           // QR Code Container (50% of screen height)
//           Expanded(
//             child: GestureDetector(
//               onTap: () {
//                 showDialog(
//                   context: context,
//                   builder: (context) => Dialog(
//                     child: Container(
//                       padding: const EdgeInsets.all(16.0),
//                       child: Column(
//                         mainAxisSize: MainAxisSize.min,
//                         children: [
//                           Text(
//                             "QR Code",
//                             style: TextStyle(
//                               fontSize: 18,
//                               fontWeight: FontWeight.bold,
//                               color: Colors.deepPurple,
//                             ),
//                           ),
//                           const SizedBox(height: 10),
//                           ClipRRect(
//                             borderRadius: BorderRadius.circular(20), // Set the border radius
//                             child: Image.network(
//                               qr,
//                               width: 250, // Increased width
//                               height: 250, // Increased height
//                               fit: BoxFit.cover,
//                               errorBuilder: (context, error, stackTrace) =>
//                               const Icon(Icons.qr_code_rounded, size: 100),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                 );
//               },
//               child: Container(
//                 color: Colors.white,
//                 child: Center(
//                   child: ClipRRect(
//                     borderRadius: BorderRadius.circular(20), // Set the border radius
//                     child: Image.network(
//                       qr,
//                       width: 250, // Increased width
//                       height: 250, // Increased height
//                       fit: BoxFit.cover,
//                       errorBuilder: (context, error, stackTrace) =>
//                       const Icon(Icons.qr_code_rounded, size: 100),
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// class UserProfileNew1 extends StatelessWidget {
//   final String title;
//   const UserProfileNew1({super.key, required this.title});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(title),
//       ),
//       body: Center(child: Text("User Profile")),
//     );
//   }
// }
//
//
//

//
// import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
// import 'dart:convert';
//
// void main() {
//   runApp(const MyApp());
// }
//
// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Profile and QR Code Viewer',
//       theme: ThemeData(
//         colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
//         useMaterial3: true,
//       ),
//       home: const QRPage(title: 'View QR and Profile Image'),
//     );
//   }
// }
//
// class QRPage extends StatefulWidget {
//   const QRPage({super.key, required this.title});
//   final String title;
//
//   @override
//   State<QRPage> createState() => _QRPageState();
// }
//
// class _QRPageState extends State<QRPage> {
//   String image = 'photo';
//   String qr = 'qr';
//   bool isLoading = true;
//
//   @override
//   void initState() {
//     super.initState();
//     senddata();
//   }
//
//   Future<void> senddata() async {
//     SharedPreferences sh = await SharedPreferences.getInstance();
//     String url = sh.getString('url') ?? '';
//     String lid = sh.getString('lid') ?? '';
//
//     if (url.isEmpty || lid.isEmpty) {
//       Fluttertoast.showToast(msg: 'Invalid URL or ID');
//       setState(() {
//         isLoading = false;
//       });
//       return;
//     }
//
//     final urls = Uri.parse("$url/student_view_profile");
//     try {
//       final response = await http.post(urls, body: {'lid': lid});
//       if (response.statusCode == 200) {
//         String status = jsonDecode(response.body)['status'];
//         if (status == 'ok') {
//           setState(() {
//             image = (sh.getString('imgurl2') ?? '') + jsonDecode(response.body)['photo'];
//             qr = (sh.getString('imgurl2') ?? '') + jsonDecode(response.body)['qr'];
//             isLoading = false;
//           });
//         } else {
//           Fluttertoast.showToast(msg: 'Not Found');
//           setState(() {
//             isLoading = false;
//           });
//         }
//       } else {
//         Fluttertoast.showToast(msg: 'Network Error');
//         setState(() {
//           isLoading = false;
//         });
//       }
//     } catch (e) {
//       Fluttertoast.showToast(msg: e.toString());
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
//         title: Text(widget.title),
//         centerTitle: true,
//         backgroundColor: Colors.blue,
//         actions: [
//           Padding(
//             padding: const EdgeInsets.only(right: 16.0),
//             child: GestureDetector(
//               onTap: () {
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(builder: (context) => const UserProfileNew1(title: 'User Profile')),
//                 );
//               },
//               child: CircleAvatar(
//                 backgroundImage: const NetworkImage(
//                   'https://via.placeholder.com/150',
//                 ),
//                 radius: 20,
//               ),
//             ),
//           ),
//         ],
//       ),
//       backgroundColor: Colors.grey.shade200,
//       body: isLoading
//           ? const Center(child: CircularProgressIndicator())
//           : SingleChildScrollView(
//         child: Column(
//           children: [
//             // Profile Image Container
//             Padding(
//               padding: const EdgeInsets.all(16.0),
//               child: Card(
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(20),
//                 ),
//                 elevation: 4,
//                 child: Container(
//                   padding: const EdgeInsets.all(16.0),
//                   child: Column(
//                     children: [
//                       const Text(
//                         "Profile Image",
//                         style: TextStyle(
//                           fontSize: 18,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                       const SizedBox(height: 10),
//                       ClipRRect(
//                         borderRadius: BorderRadius.circular(20),
//                         child: Image.network(
//                           image,
//                           width: 250,
//                           height: 250,
//                           fit: BoxFit.cover,
//                           errorBuilder: (context, error, stackTrace) =>
//                           const Icon(Icons.image_not_supported, size: 100),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//
//             // QR Code Container
//             Padding(
//               padding: const EdgeInsets.all(16.0),
//               child: Card(
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(20),
//                 ),
//                 elevation: 4,
//                 child: GestureDetector(
//                   onTap: () {
//                     showDialog(
//                       context: context,
//                       builder: (context) => Dialog(
//                         child: Container(
//                           padding: const EdgeInsets.all(16.0),
//                           child: Column(
//                             mainAxisSize: MainAxisSize.min,
//                             children: [
//                               const Text(
//                                 "QR Code",
//                                 style: TextStyle(
//                                   fontSize: 18,
//                                   fontWeight: FontWeight.bold,
//                                   color: Colors.blue,
//                                 ),
//                               ),
//                               const SizedBox(height: 10),
//                               ClipRRect(
//                                 borderRadius: BorderRadius.circular(20),
//                                 child: Image.network(
//                                   qr,
//                                   width: 250,
//                                   height: 250,
//                                   fit: BoxFit.cover,
//                                   errorBuilder: (context, error, stackTrace) =>
//                                   const Icon(Icons.qr_code_rounded, size: 100),
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ),
//                     );
//                   },
//                   child: Container(
//                     padding: const EdgeInsets.all(16.0),
//                     child: Column(
//                       children: [
//                         const Text(
//                           "QR Code",
//                           style: TextStyle(
//                             fontSize: 18,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                         const SizedBox(height: 10),
//                         ClipRRect(
//                           borderRadius: BorderRadius.circular(20),
//                           child: Image.network(
//                             qr,
//                             width: 250,
//                             height: 250,
//                             fit: BoxFit.cover,
//                             errorBuilder: (context, error, stackTrace) =>
//                             const Icon(Icons.qr_code_rounded, size: 100),
//                           ),
//                         ),
//                       ],
//                     ),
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
// class UserProfileNew1 extends StatelessWidget {
//   final String title;
//   const UserProfileNew1({super.key, required this.title});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(title),
//         backgroundColor: Colors.blue,
//       ),
//       body: const Center(child: Text("User Profile")),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Profile and QR Code Viewer',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const QRPage(title: 'View QR and Profile Image'),
    );
  }
}

class QRPage extends StatefulWidget {
  const QRPage({super.key, required this.title});
  final String title;

  @override
  State<QRPage> createState() => _QRPageState();
}

class _QRPageState extends State<QRPage> {
  String image = 'photo';
  String qr = 'qr';
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    senddata();
  }

  Future<void> senddata() async {
    SharedPreferences sh = await SharedPreferences.getInstance();
    String url = sh.getString('url') ?? '';
    String lid = sh.getString('lid') ?? '';

    if (url.isEmpty || lid.isEmpty) {
      Fluttertoast.showToast(msg: 'Invalid URL or ID');
      setState(() {
        isLoading = false;
      });
      return;
    }

    final urls = Uri.parse("$url/student_view_profile");
    try {
      final response = await http.post(urls, body: {'lid': lid});
      if (response.statusCode == 200) {
        String status = jsonDecode(response.body)['status'];
        if (status == 'ok') {
          setState(() {
            image = (sh.getString('imgurl2') ?? '') + jsonDecode(response.body)['photo'];
            qr = (sh.getString('imgurl2') ?? '') + jsonDecode(response.body)['qr'];
            isLoading = false;
          });
        } else {
          Fluttertoast.showToast(msg: 'Not Found');
          setState(() {
            isLoading = false;
          });
        }
      } else {
        Fluttertoast.showToast(msg: 'Network Error');
        setState(() {
          isLoading = false;
        });
      }
    } catch (e) {
      Fluttertoast.showToast(msg: e.toString());
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDF6E3),
      appBar: AppBar(
        title: Text(widget.title),
        centerTitle: true,
        backgroundColor: const Color(0xFF2E4057),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const UserProfileNew1(title: 'User Profile')),
                );
              },
              child: CircleAvatar(
                backgroundImage: const NetworkImage(
                  'https://via.placeholder.com/150',
                ),
                radius: 20,
              ),
            ),
          ),
        ],
      ),

      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Profile Image
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.network(
                image,
                width: 250,
                height: 250,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                const Icon(Icons.image_not_supported, size: 100),
              ),
            ),
            const SizedBox(height: 20),
            // QR Code
            GestureDetector(
              onTap: () {
                showDialog(
                  context: context,
                  builder: (context) => Dialog(
                    child: Container(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Text(
                            "QR Code",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.blue,
                            ),
                          ),
                          const SizedBox(height: 10),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(20),
                            child: Image.network(
                              qr,
                              width: 250,
                              height: 250,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) =>
                              const Icon(Icons.qr_code_rounded, size: 100),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.network(
                  qr,
                  width: 250,
                  height: 250,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) =>
                  const Icon(Icons.qr_code_rounded, size: 100),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class UserProfileNew1 extends StatelessWidget {
  final String title;
  const UserProfileNew1({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        backgroundColor: Colors.blue,
      ),
      body: const Center(child: Text("User Profile")),
    );
  }
}
