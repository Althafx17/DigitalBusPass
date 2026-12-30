// import 'dart:convert';
//
//
// import 'package:digipass/home.dart';
// import 'package:digipass/reg.dart';
// import 'package:digipass/viewstuddemo.dart';
// import 'package:flutter/material.dart';
//
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
//
// import 'Registration.dart';
// import 'Staffhome.dart';
//
//
//
// class login extends StatefulWidget {
//   const login({super.key});
//
//   @override
//   State<login> createState() => _loginState();
// }
//
// class _loginState extends State<login> {
//
//
//   final TextEditingController usernameController = TextEditingController();
//   final TextEditingController passwordController = TextEditingController();
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Login"),
//       ),
//       body: SafeArea(
//         child: Center(
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             crossAxisAlignment: CrossAxisAlignment.center,
//             children: [
//               Padding(
//                 padding: const EdgeInsets.all(8.0),
//                 child: TextFormField(
//                   controller: usernameController,
//                   decoration: const InputDecoration(
//                     filled: true,
//                     fillColor: Colors.white,
//                     border: OutlineInputBorder(),
//                     hintText: "Username",
//                   ),
//                 ),
//               ),
//               Padding(
//                 padding: const EdgeInsets.all(8.0),
//                 child: TextFormField(
//                   controller: passwordController,
//                   decoration: const InputDecoration(
//                     filled: true,
//                     fillColor: Colors.white,
//                     border: OutlineInputBorder(),
//                     hintText: "Password",
//                   ),
//                 ),
//               ),
//               Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Padding(
//                       padding: EdgeInsets.all(16.0),
//                       child: ElevatedButton(
//                         onPressed: () {
//                           Navigator.push(context,
//                               MaterialPageRoute(builder: (context) => RegMain()));
//                         },
//                         child: Text("Registration"),
//                       ),
//                     ),
//                     Padding(
//                       padding: const EdgeInsets.all(16.0),
//                       child: ElevatedButton(
//                         onPressed: ()async {
//                           final sh = await SharedPreferences.getInstance();
//                           String Uname=usernameController.text.toString();
//                           String Passwd=passwordController.text.toString();
//                           String url = sh.getString("url").toString();
//                           print("okkkkkkkkkkkkkkkkk");
//                           var data = await http.post(
//                               Uri.parse(url+"android_login"),
//                               body: {'username':Uname,
//                                 "password":Passwd,
//                               });
//                           var jasondata = json.decode(data.body);
//                           String status=jasondata['task'].toString();
//                           String type=jasondata['type'].toString();
//                           if(status=="ok") {
//                             if (type == 'students') {
//                               String lid = jasondata['lid'].toString();
//                               sh.setString("lid", lid);
//                               Navigator.push(context,
//                                   MaterialPageRoute(
//                                       builder: (context) => UserHome()));
//                             }
//                             else if (type == 'busstaff') {
//                               String lid = jasondata['lid'].toString();
//                               sh.setString("lid", lid);
//                               Navigator.push(context,
//                                   MaterialPageRoute(
//                                       builder: (context) => ViewStudentsPage()));
//                             }
//                             else{
//                               print("error");
//
//                             }
//                           }
//                           else{
//                             print("error");
//
//                           }
//
//                         },
//                         child: const Text("Login"),
//                       ),
//                     )
//                   ]),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
//
// import 'dart:convert';
// import 'dart:ui'; // Import added here
//
// import 'package:digipass/home.dart';
// import 'package:digipass/reg.dart';
// import 'package:digipass/viewstuddemo.dart';
// import 'package:flutter/material.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
//
// import 'Registration.dart';
// import 'Staffhome.dart';
//
// class login extends StatefulWidget {
//   const login({super.key});
//
//   @override
//   State<login> createState() => _loginState();
// }
//
// class _loginState extends State<login> {
//   final TextEditingController usernameController = TextEditingController();
//   final TextEditingController passwordController = TextEditingController();
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Stack(
//         children: [
//           // Blur Background
//           Container(
//             decoration: const BoxDecoration(
//               gradient: LinearGradient(
//                 colors: [
//                   Color(0xFF0D47A1),
//                   Color(0xFF1976D2),
//                   Color(0xFF42A5F5),
//                 ],
//                 begin: Alignment.topLeft,
//                 end: Alignment.bottomRight,
//               ),
//             ),
//           ),
//           Positioned.fill(
//             child: BackdropFilter(
//               filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
//               child: Container(
//                 color: Colors.black.withOpacity(0.3),
//               ),
//             ),
//           ),
//           SafeArea(
//             child: Center(
//               child: SingleChildScrollView(
//                 child: Padding(
//                   padding: const EdgeInsets.symmetric(horizontal: 24.0),
//                   child: Column(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     crossAxisAlignment: CrossAxisAlignment.center,
//                     children: [
//                       // Title
//                       Text(
//                         "DIGI-PASS",
//                         style: TextStyle(
//                           fontSize: 32,
//                           fontWeight: FontWeight.bold,
//                           color: Colors.white,
//                         ),
//                       ),
//                       const SizedBox(height: 8),
//                       Text(
//                         "Login to continue",
//                         style: TextStyle(
//                           fontSize: 16,
//                           color: Colors.white70,
//                         ),
//                       ),
//                       const SizedBox(height: 32),
//
//                       // Username Field
//                       TextFormField(
//                         controller: usernameController,
//                         style: TextStyle(color: Colors.white),
//                         decoration: InputDecoration(
//                           filled: true,
//                           fillColor: Colors.white.withOpacity(0.1),
//                           border: OutlineInputBorder(
//                             borderRadius: BorderRadius.circular(12),
//                             borderSide: BorderSide.none,
//                           ),
//                           hintText: "Username",
//                           hintStyle: TextStyle(color: Colors.white70),
//                           prefixIcon: Icon(Icons.person, color: Colors.white70),
//                         ),
//                       ),
//                       const SizedBox(height: 16),
//
//                       // Password Field
//                       TextFormField(
//                         controller: passwordController,
//                         obscureText: true,
//                         style: TextStyle(color: Colors.white),
//                         decoration: InputDecoration(
//                           filled: true,
//                           fillColor: Colors.white.withOpacity(0.1),
//                           border: OutlineInputBorder(
//                             borderRadius: BorderRadius.circular(12),
//                             borderSide: BorderSide.none,
//                           ),
//                           hintText: "Password",
//                           hintStyle: TextStyle(color: Colors.white70),
//                           prefixIcon: Icon(Icons.lock, color: Colors.white70),
//                         ),
//                       ),
//                       const SizedBox(height: 32),
//
//                       // Buttons
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           // Registration Button
//                           ElevatedButton(
//                             onPressed: () {
//                               Navigator.push(
//                                   context,
//                                   MaterialPageRoute(
//                                       builder: (context) => RegMain()));
//                             },
//                             style: ElevatedButton.styleFrom(
//                               backgroundColor: Colors.white.withOpacity(0.1),
//                               padding: EdgeInsets.symmetric(
//                                   horizontal: 24, vertical: 12),
//                               shape: RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.circular(12),
//                               ),
//                             ),
//                             child: Text(
//                               "sign up",
//                               style: TextStyle(color: Colors.white),
//                             ),
//                           ),
//
//                           // Login Button
//                           ElevatedButton(
//                             onPressed: () async {
//                               final sh = await SharedPreferences.getInstance();
//                               String Uname = usernameController.text.toString();
//                               String Passwd = passwordController.text.toString();
//                               String url = sh.getString("url").toString();
//                               print("Logging in...");
//                               var data = await http.post(
//                                 Uri.parse(url + "android_login"),
//                                 body: {
//                                   'username': Uname,
//                                   "password": Passwd,
//                                 },
//                               );
//                               var jsondata = json.decode(data.body);
//                               String status = jsondata['task'].toString();
//                               String type = jsondata['type'].toString();
//                               if (status == "ok") {
//                                 if (type == 'students') {
//                                   String lid = jsondata['lid'].toString();
//                                   sh.setString("lid", lid);
//                                   Navigator.push(
//                                       context,
//                                       MaterialPageRoute(
//                                           builder: (context) => UserHome()));
//                                 } else if (type == 'busstaff') {
//                                   String lid = jsondata['lid'].toString();
//                                   sh.setString("lid", lid);
//                                   Navigator.push(
//                                       context,
//                                       MaterialPageRoute(
//                                           builder: (context) =>
//                                               ViewStudentsPage()));
//                                 } else {
//                                   print("Error: Unknown user type");
//                                 }
//                               } else {
//                                 print("Error: Login failed");
//                               }
//                             },
//                             style: ElevatedButton.styleFrom(
//                               backgroundColor: Colors.blueAccent,
//                               padding: EdgeInsets.symmetric(
//                                   horizontal: 24, vertical: 12),
//                               shape: RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.circular(12),
//                               ),
//                             ),
//                             child: const Text(
//                               "Login",
//                               style: TextStyle(color: Colors.white),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ],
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
// import 'dart:convert';
// import 'dart:ui'; // Import added here
//
// import 'package:digipass/home.dart';
// import 'package:digipass/reg.dart';
// import 'package:digipass/viewstuddemo.dart';
// import 'package:flutter/material.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
//
// import 'Registration.dart';
// import 'Staffhome.dart';
//
// class login extends StatefulWidget {
//   const login({super.key});
//
//   @override
//   State<login> createState() => _loginState();
// }
//
// class _loginState extends State<login> {
//   final TextEditingController usernameController = TextEditingController();
//   final TextEditingController passwordController = TextEditingController();
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Stack(
//         children: [
//           // Blur Background
//           Container(
//             decoration: const BoxDecoration(
//               gradient: LinearGradient(
//                 colors: [
//                   Color(0xFF0D47A1),
//                   Color(0xFF1976D2),
//                   Color(0xFF42A5F5),
//                 ],
//                 begin: Alignment.topLeft,
//                 end: Alignment.bottomRight,
//               ),
//             ),
//           ),
//           Positioned.fill(
//             child: BackdropFilter(
//               filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
//               child: Container(
//                 color: Colors.black.withOpacity(0.3),
//               ),
//             ),
//           ),
//           SafeArea(
//             child: Center(
//               child: SingleChildScrollView(
//                 child: Padding(
//                   padding: const EdgeInsets.symmetric(horizontal: 24.0),
//                   child: Column(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     crossAxisAlignment: CrossAxisAlignment.center,
//                     children: [
//                       // Title
//                       Text(
//                         "DIGI-PASS",
//                         style: TextStyle(
//                           fontSize: 36,
//                           fontWeight: FontWeight.bold,
//                           color: Colors.white,
//                         ),
//                       ),
//                       const SizedBox(height: 8),
//                       Text(
//                         "Login to continue",
//                         style: TextStyle(
//                           fontSize: 16,
//                           color: Colors.white70,
//                         ),
//                       ),
//                       const SizedBox(height: 32),
//
//                       // Username Field
//                       TextFormField(
//                         controller: usernameController,
//                         style: TextStyle(color: Colors.white),
//                         decoration: InputDecoration(
//                           filled: true,
//                           fillColor: Colors.white.withOpacity(0.1),
//                           border: OutlineInputBorder(
//                             borderRadius: BorderRadius.circular(12),
//                             borderSide: BorderSide.none,
//                           ),
//                           hintText: "Username",
//                           hintStyle: TextStyle(color: Colors.white70),
//                           prefixIcon: Icon(Icons.person, color: Colors.white70),
//                         ),
//                       ),
//                       const SizedBox(height: 16),
//
//                       // Password Field
//                       TextFormField(
//                         controller: passwordController,
//                         obscureText: true,
//                         style: TextStyle(color: Colors.white),
//                         decoration: InputDecoration(
//                           filled: true,
//                           fillColor: Colors.white.withOpacity(0.1),
//                           border: OutlineInputBorder(
//                             borderRadius: BorderRadius.circular(12),
//                             borderSide: BorderSide.none,
//                           ),
//                           hintText: "Password",
//                           hintStyle: TextStyle(color: Colors.white70),
//                           prefixIcon: Icon(Icons.lock, color: Colors.white70),
//                         ),
//                       ),
//                       const SizedBox(height: 32),
//
//                       // Buttons
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           // Registration Button
//                           ElevatedButton(
//                             onPressed: () {
//                               Navigator.push(
//                                   context,
//                                   MaterialPageRoute(
//                                       builder: (context) => RegMain()));
//                             },
//                             style: ElevatedButton.styleFrom(
//                               backgroundColor: Colors.white.withOpacity(0.1),
//                               padding: EdgeInsets.symmetric(
//                                   horizontal: 32, vertical: 16),
//                               shape: RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.circular(20),
//                               ),
//                             ),
//                             child: Text(
//                               "Sign Up",
//                               style: TextStyle(
//                                 color: Colors.white,
//                                 fontSize: 16,
//                                 fontWeight: FontWeight.w600,
//                               ),
//                             ),
//                           ),
//                           const SizedBox(width: 16),
//                           // Login Button
//                           ElevatedButton(
//                             onPressed: () async {
//                               final sh = await SharedPreferences.getInstance();
//                               String Uname = usernameController.text.toString();
//                               String Passwd = passwordController.text.toString();
//                               String url = sh.getString("url").toString();
//                               print("Logging in...");
//                               var data = await http.post(
//                                 Uri.parse(url + "android_login"),
//                                 body: {
//                                   'username': Uname,
//                                   "password": Passwd,
//                                 },
//                               );
//                               var jsondata = json.decode(data.body);
//                               String status = jsondata['task'].toString();
//                               String type = jsondata['type'].toString();
//                               if (status == "ok") {
//                                 if (type == 'students') {
//                                   String lid = jsondata['lid'].toString();
//                                   sh.setString("lid", lid);
//                                   Navigator.push(
//                                       context,
//                                       MaterialPageRoute(
//                                           builder: (context) => UserHome()));
//                                 } else if (type == 'busstaff') {
//                                   String lid = jsondata['lid'].toString();
//                                   sh.setString("lid", lid);
//                                   Navigator.push(
//                                       context,
//                                       MaterialPageRoute(
//                                           builder: (context) =>
//                                               ViewStudentsPage()));
//                                 } else {
//                                   print("Error: Unknown user type");
//                                 }
//                               } else {
//                                 print("Error: Login failed");
//                               }
//                             },
//                             style: ElevatedButton.styleFrom(
//                               backgroundColor: Colors.blueAccent,
//                               padding: EdgeInsets.symmetric(
//                                   horizontal: 32, vertical: 16),
//                               shape: RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.circular(20),
//                               ),
//                             ),
//                             child: const Text(
//                               "Login",
//                               style: TextStyle(
//                                 color: Colors.white,
//                                 fontSize: 16,
//                                 fontWeight: FontWeight.w600,
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                       const SizedBox(height: 24),
//
//                       // Divider and extra decoration
//                       Divider(
//                         color: Colors.white24,
//                         thickness: 1,
//                         indent: 40,
//                         endIndent: 40,
//                       ),
//                       const SizedBox(height: 8),
//                       Text(
//                         "",
//                         style: TextStyle(
//                           color: Colors.white70,
//                           fontSize: 14,
//                         ),
//                       ),
//                     ],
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
import 'dart:convert';
import 'dart:ui'; // Import added here

import 'package:digipass/home.dart';
import 'package:digipass/location_service.dart';
import 'package:digipass/reg.dart';
import 'package:digipass/viewstuddemo.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

import 'Registration.dart';
import 'Staffhome.dart';

class login extends StatefulWidget {
  const login({super.key});

  @override
  State<login> createState() => _loginState();
}

class _loginState extends State<login> {
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Blur Background
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xFF0D47A1),
                  Color(0xFF1976D2),
                  Color(0xFF42A5F5),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
          Positioned.fill(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
              child: Container(
                color: Colors.black.withOpacity(0.3),
              ),
            ),
          ),
          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // Logo
                      Container(
                        width: 100,
                        height: 100,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white,
                        ),
                        child: Center(
                          child: Icon(
                            Icons.train, // Using train icon as the closest match
                            size: 60,
                            color: Color(0xFF0D47A1),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),

                      // Title
                      Text(
                        "DIGI-PASS",
                        style: TextStyle(
                          fontSize: 36,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        "Login to continue",
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.white70,
                        ),
                      ),
                      const SizedBox(height: 32),

                      // Username Field
                      TextFormField(
                        controller: usernameController,
                        style: TextStyle(color: Colors.white),
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: Colors.white.withOpacity(0.1),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide.none,
                          ),
                          hintText: "Username",
                          hintStyle: TextStyle(color: Colors.white70),
                          prefixIcon: Icon(Icons.person, color: Colors.white70),
                        ),
                      ),
                      const SizedBox(height: 16),

                      // Password Field
                      TextFormField(
                        controller: passwordController,
                        obscureText: true,
                        style: TextStyle(color: Colors.white),
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: Colors.white.withOpacity(0.1),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide.none,
                          ),
                          hintText: "Password",
                          hintStyle: TextStyle(color: Colors.white70),
                          prefixIcon: Icon(Icons.lock, color: Colors.white70),
                        ),
                      ),
                      const SizedBox(height: 32),

                      // Buttons
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // Registration Button
                          ElevatedButton(
                            onPressed: () {
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) => RegMain()));
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.white.withOpacity(0.1),
                              padding: EdgeInsets.symmetric(
                                  horizontal: 32, vertical: 16),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20),
                              ),
                            ),
                            child: Text(
                              "Sign Up",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          const SizedBox(width: 16),
                          // Login Button
                          ElevatedButton(
                            onPressed: () async {
                              final sh = await SharedPreferences.getInstance();
                              String Uname = usernameController.text.toString();
                              String Passwd = passwordController.text.toString();
                              String url = sh.getString("url").toString();
                              print("Logging in...");
                              var data = await http.post(
                                Uri.parse(url + "android_login"),
                                body: {
                                  'username': Uname,
                                  "password": Passwd,
                                },
                              );
                              var jsondata = json.decode(data.body);
                              String status = jsondata['task'].toString();
                              String type = jsondata['type'].toString();
                              if (status == "ok") {
                                if (type == 'students') {
                                  String lid = jsondata['lid'].toString();
                                  sh.setString("lid", lid);

                                  sh.setString("type", type);
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) => ShakeDetectionDemo())); Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) => UserHome()));
                                } else if (type == 'busstaff') {
                                  String lid = jsondata['lid'].toString();
                                  sh.setString("lid", lid);
                                  sh.setString("type", type);
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) => ShakeDetectionDemo()));
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) =>
                                              ViewStudentsPage()));
                                } else {
                                  print("Error: Unknown user type");
                                }
                              } else {
                                print("Error: Login failed");
                              }
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.blueAccent,
                              padding: EdgeInsets.symmetric(
                                  horizontal: 32, vertical: 16),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20),
                              ),
                            ),
                            child: const Text(
                              "Login",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),

                      // Divider and extra decoration
                      Divider(
                        color: Colors.white24,
                        thickness: 1,
                        indent: 40,
                        endIndent: 40,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        "",
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}


