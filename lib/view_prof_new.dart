//
//
// import 'package:flutter/material.dart';
// import 'dart:convert';
//
// import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';
//
//
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
//
// import 'dart:convert';
//
// import 'home.dart';
//
//
//
//
// void main() {
//   runApp(const MyApp());
// }
//
// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//
//   // This widget is the root of your application.
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: '',
//       theme: ThemeData(
//
//         colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
//         useMaterial3: true,
//       ),
//       // home:  (title: 'Sent Complaint'),
//     );
//   }
// }
//
//
// class userProfile_new1 extends StatefulWidget {
//   const userProfile_new1({super.key, required this.title});
//
//
//   final String title;
//
//   @override
//   State<userProfile_new1> createState() => _userProfile_new1State();
// }
// class _userProfile_new1State extends State<userProfile_new1> {
//   @override
//   void initState() {
//     // TODO: implement initState
//     super.initState();
//     senddata();
//   }
//
//
//
//
//   String BUSROUTE='BUSROUTE';
//   String qr='qr';
//   String name='name';
//   String email='email';
//   String phone='phone';
//   String admissions='admissions';
//
//   String address='address';
//   String departmentl='departmentl';
//   String batch='batch';
//   String image='photo';
//
//
//
//   @override
//   Widget build(BuildContext context) {
//     return WillPopScope(
//       onWillPop: () async{
//         Navigator.push(context, MaterialPageRoute(builder: (context) =>UserHome (),));
//
//         return false;
//
//       },
//       child: Scaffold(
//         backgroundColor: Colors.grey.shade300,
//         body: SingleChildScrollView(
//           child: Stack(
//             children: [
//               SizedBox(
//                 height: 280,
//                 width: double.infinity,
//                 child: Image.network(
//                   image,
//                   fit: BoxFit.cover,
//                 ),
//               ),
//               Container(
//                 margin: EdgeInsets.fromLTRB(16.0, 240.0, 16.0, 16.0),
//                 child: InkWell(
//                   onTap: (){
//                     showDialog(context: context, builder: (context) => Image.network(image),);
//                   },
//                   child: Column(
//                     children: [
//                       Stack(
//                         children: [
//                           Container(
//                             padding: EdgeInsets.all(16.0),
//                             margin: EdgeInsets.only(top: 16.0),
//                             decoration: BoxDecoration(
//                                 color: Colors.white,
//                                 borderRadius: BorderRadius.circular(20.0)),
//                             child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 Container(
//                                     margin: const EdgeInsets.only(left: 110.0),
//                                     child: Row(
//                                       // mainAxisAlignment: MainAxisAlignment.start,
//                                       crossAxisAlignment: CrossAxisAlignment.start,
//                                       children: [
//                                         Column(
//                                           crossAxisAlignment:
//                                           CrossAxisAlignment.start,
//                                           mainAxisAlignment:
//                                           MainAxisAlignment.start,
//                                           children: [
//                                             Text(
//                                               name,
//                                               style: Theme.of(context)
//                                                   .textTheme
//                                                   .headline6,
//                                             ),
//
//                                             SizedBox(
//                                               height: 40,
//                                             )
//                                           ],
//                                         ),
//                                         Spacer(),
//                                         // CircleAvatar(
//                                         //   backgroundColor: Colors.blueAccent,
//                                         //   child: IconButton(
//                                         //       onPressed: () {
//                                         //         Navigator.push(context, MaterialPageRoute(builder: (context) => edit_profile(title: '',),));
//                                         //       },
//                                         //       icon: Icon(
//                                         //         Icons.edit_outlined,
//                                         //         color: Colors.white,
//                                         //         size: 18,
//                                         //       )
//                                         //   ),
//                                         // )
//                                       ],
//                                     )),
//                                 // SizedBox(height: 10.0),
//                                 Row(
//                                   children: [
//
//                                   ],
//                                 ),
//                               ],
//                             ),
//                           ),
//                           Container(
//                             height: 90,
//                             width: 90,
//                             decoration: BoxDecoration(
//                                 borderRadius: BorderRadius.circular(20.0),
//                                 image:  DecorationImage(
//                                     image: NetworkImage(
//                                         image),
//                                     fit: BoxFit.cover)),
//                             margin: EdgeInsets.only(left: 20.0),
//                           ),
//                         ],
//                       ),
//                       const SizedBox(height: 20.0),
//                       Container(
//                         decoration: BoxDecoration(
//                           color: Colors.white,
//                           borderRadius: BorderRadius.circular(20.0),
//                         ),
//                         child: Column(
//                           children:  [
//                             ListTile(
//                               title: Text("Profile Information"),
//                             ),
//                             Divider(),
//
//                             ListTile(
//                               title: Text('Address'),
//                               subtitle: Text( '${address} \n  '),
//                               leading: Icon(Icons.location_city),
//                             ),
//
//
//
//                             ListTile(
//                               title: Text('Email'),
//                               subtitle: Text(email),
//                               leading: Icon(Icons.mail_outline),
//                             ),
//                             ListTile(
//                               title: Text("Phone"),
//                               subtitle: Text(phone),
//                               leading: Icon(Icons.phone),
//                             ),  ListTile(
//                               title: Text("Bus Route"),
//                               subtitle: Text(BUSROUTE),
//                               leading: Icon(Icons.bus_alert),
//                             ), ListTile(
//                               title: Text("Department"),
//                               subtitle: Text(departmentl),
//                               leading: Icon(Icons.school),
//                             ), ListTile(
//                               title: Text("Batch"),
//                               subtitle: Text(batch),
//                               leading: Icon(Icons.school),
//                             ),
//                             ListTile(
//                               title: Text("Admission"),
//                               subtitle: Text(admissions),
//                               leading: Icon(Icons.school),
//                             ), ListTile(
//                               title: Text("qr"),
//                               subtitle: Text(qr),
//                               leading: Icon(Icons.school),
//                             ),
//
//
//
//
//                             SizedBox(
//                               height: 10,
//                             ),
//
//
//                           ],
//                         ),
//                       )
//                     ],
//                   ),
//                 ),
//               ),
//               Positioned(
//                 top: 60,
//                 left: 20,
//                 child: MaterialButton(
//                   minWidth: 0.2,
//                   elevation: 0.2,
//                   color: Colors.white,
//                   child: const Icon(Icons.arrow_back_ios_outlined,
//                       color: Colors.indigo),
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(30.0),
//                   ),
//                   onPressed: () {
//
//                     Navigator.push(context, MaterialPageRoute(builder: (context) =>UserHome (),));
//
//
//
//                   },
//                 ),
//               ),
//
//             ],
//
//           ),
//
//         ),
//
//       ),
//     );
//   }
//
//
//
//
//
// void senddata()async{
//
//
//
//     SharedPreferences sh=await SharedPreferences.getInstance();
//     String url=sh.getString('url').toString();
//     String lid=sh.getString('lid').toString();
//     final urls=Uri.parse(url+"student_view_profile");
//     try{
//       final response=await http.post(urls,body:{
//         'lid':lid,
//       });
//       if (response.statusCode == 200) {
//         String status = jsonDecode(response.body)['status'];
//         if (status=='ok') {
//
//
//
//
//
//
//           setState(() {
//             // qr=jsonDecode(response.body)['qr'].toString();
//             BUSROUTE=jsonDecode(response.body)['BUSROUTE'].toString();
//             email=jsonDecode(response.body)['email'].toString();
//             name=jsonDecode(response.body)['name'].toString();
//             phone=jsonDecode(response.body)['phone'].toString();
//             admissions=jsonDecode(response.body)['admissions'].toString();
//             address=jsonDecode(response.body)['address'].toString();
//             departmentl=jsonDecode(response.body)['departmentl'].toString();
//             batch=jsonDecode(response.body)['batch'].toString();
//
//
//
//             qr=sh.getString('imgurl2').toString()+jsonDecode(response.body)['qr'];
//             image=sh.getString('imgurl2').toString()+jsonDecode(response.body)['photo'];
//
//
//
//
//
//
//
//
//           });
//
//         }else {
//           Fluttertoast.showToast(msg: 'Not Found');
//         }
//       }
//       else {
//         Fluttertoast.showToast(msg: 'Network Error');
//       }
//     }
//     catch (e){
//       Fluttertoast.showToast(msg: e.toString());
//     }
//
//   }
//
// }
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import 'home.dart';

class UserProfile extends StatefulWidget {
  const UserProfile({super.key, required this.title});
  final String title;

  @override
  State<UserProfile> createState() => _UserProfileState();
}

class _UserProfileState extends State<UserProfile> {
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

  @override
  void initState() {
    super.initState();
    fetchData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        elevation: 0,
        backgroundColor:const Color(0xFF2E4057),
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => UserHome())),
        ),
        title: Text("Profile", style: TextStyle(color: Colors.white)),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  height: 180,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Colors.blue.shade800, Colors.blue.shade400],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                ),
                CircleAvatar(
                  radius: 100,
                  backgroundImage: NetworkImage(image),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Text(
              name,
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.blue.shade800),
            ),
            const SizedBox(height: 10),
            ProfileInfoCard(
              icon: Icons.location_city,
              label: 'Address',
              value: address,
            ),
            ProfileInfoCard(
              icon: Icons.mail_outline,
              label: 'Email',
              value: email,
            ),
            ProfileInfoCard(
              icon: Icons.phone,
              label: 'Phone',
              value: phone,
            ),
            ProfileInfoCard(
              icon: Icons.bus_alert,
              label: 'Bus Route',
              value: busRoute,
            ),
            ProfileInfoCard(
              icon: Icons.school,
              label: 'Department',
              value: department,
            ),
            ProfileInfoCard(
              icon: Icons.school,
              label: 'Batch',
              value: batch,
            ),
            ProfileInfoCard(
              icon: Icons.account_balance,
              label: 'Admission',
              value: admissions,
            ),
            // ProfileInfoCard(
            //   icon: Icons.qr_code,
            //   label: 'QR',
            //   value: qr,
            // ),
          ],
        ),
      ),
    );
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
            busRoute = data['BUSROUTE'].toString(); // Ensure this is a string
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
}

// Custom widget for displaying profile information with icons
class ProfileInfoCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const ProfileInfoCard({
    Key? key,
    required this.icon,
    required this.label,
    required this.value,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      child: ListTile(
        leading: Icon(icon, color: Colors.blue.shade800),
        title: Text(label, style: TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(value),
      ),
    );
  }
}
