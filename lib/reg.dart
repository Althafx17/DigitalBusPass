import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import 'dart:io';

import 'login.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.from(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromRGBO(32, 63, 129, 1.0),
        ),
      ),
      home: const RegMain(),
    );
  }
}

class RegMain extends StatefulWidget {
  const RegMain({Key? key}) : super(key: key);

  @override
  State<RegMain> createState() => _RegMainState();
}

class _RegMainState extends State<RegMain> {
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController batchController = TextEditingController();
  TextEditingController addressController = TextEditingController();
  TextEditingController admissionController = TextEditingController();
  TextEditingController departmentController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController busrouteController = TextEditingController();
  TextEditingController usernameController = TextEditingController();

  List<int> collegeId = [];
  List<String> collegeNames = [];
  String dropdownValue1 = "";
  List<String>STOPS = [];
  List<String>STOPS_ids = [];
  String dropdownValue2 = "";

  final _formKey = GlobalKey<FormState>();

  bool _obscurePassword = true;

  File? _selectedImage;
  String? _encodedImage;
  String photo = '';

  @override
  void initState() {
    super.initState();
    getData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(30.0),
          child: Column(
            children: [
              _selectedImage != null
                  ? InkWell(
                child: Image.file(
                  _selectedImage!,
                  height: 400,
                ),
                onTap: _checkPermissionAndChooseImage,
              )
                  : InkWell(
                onTap: _checkPermissionAndChooseImage,
                child: Column(
                  children: [
                    Image.network(
                      'https://cdn.pixabay.com/photo/2017/11/10/05/24/select-2935439_1280.png',
                      height: 200,
                      width: 200,
                    ),
                    const Text(
                      'Select Image',
                      style: TextStyle(color: Colors.cyan),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 60),
              _buildTextFormField(nameController, 'Name', Icons.person_outline),
              const SizedBox(height: 10),
              _buildTextFormField(
                  emailController, 'Email', Icons.email, TextInputType.emailAddress),
              const SizedBox(height: 10),
              _buildTextFormField(
                  phoneController, 'Phone', Icons.phone, TextInputType.number),
              const SizedBox(height: 10),
              _buildTextFormField(addressController, 'Address', Icons.place),
              const SizedBox(height: 10),
              _buildTextFormField(batchController, 'Batch', null),
              const SizedBox(height: 10),
              _buildTextFormField(departmentController, 'Department', null),
              const SizedBox(height: 10),
              _buildTextFormField(admissionController, 'Admission', null),
              const SizedBox(height: 10),
              _buildDropdown(),
              const SizedBox(height: 10),
              _buildDropdown2(),
              const SizedBox(height: 10),
              _buildTextFormField(usernameController, 'Username', null),
              const SizedBox(height: 10),
              _buildPasswordField(),
              const SizedBox(height: 60),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size.fromHeight(50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    print("okkkkkkkkkkkkkkkkkkkkkkk");
                    _sendData();
                  }
                },
                child: const Text("Sign Up"),
              ),
            ],
          ),
        ),
      ),
    );
  }

  TextFormField _buildTextFormField(TextEditingController controller, String label,
      IconData? icon, [TextInputType keyboardType = TextInputType.text]) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: icon != null ? Icon(icon) : null,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
      validator: (String? value) {
        if (value == null || value.isEmpty) {
          return "Please enter $label.";
        }
        return null;
      },
    );
  }

  DropdownButton<String> _buildDropdown() {
    return DropdownButton<String>(
      value: dropdownValue1,
      onChanged: (String? value) {
        selststop(value!);
        setState(() {
          dropdownValue1 = value!;

        });
      },
      items: collegeNames.map((String value) {
        return DropdownMenuItem(
          value: value,
          child: Text(value),
        );
      }).toList(),
    );
  }
  DropdownButton<String> _buildDropdown2() {
    return DropdownButton<String>(
      value: dropdownValue2,
      onChanged: (String? value) {
        setState(() {
          dropdownValue2 = value!;
        });
      },
      items: STOPS.map((String value) {
        return DropdownMenuItem(
          value: value,
          child: Text(value),
        );
      }).toList(),
    );
  }
  TextFormField _buildPasswordField() {
    return TextFormField(
      controller: passwordController,
      obscureText: _obscurePassword,
      keyboardType: TextInputType.visiblePassword,
      decoration: InputDecoration(
        labelText: "Password",
        prefixIcon: const Icon(Icons.password_outlined),
        suffixIcon: IconButton(
          onPressed: () {
            setState(() {
              _obscurePassword = !_obscurePassword;
            });
          },
          icon: _obscurePassword
              ? const Icon(Icons.visibility_outlined)
              : const Icon(Icons.visibility_off_outlined),
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
      validator: (String? value) {
        if (value == null || value.length < 8) {
          return "Please enter New Password (minimum 8 digits).";
        }
        return null;
      },
    );
  }

  void _sendData() async {
    String uname = nameController.text;
    String email = emailController.text;
    String phone = phoneController.text;
    String address = addressController.text;
    String batch = batchController.text;
    String department = departmentController.text;
    String admission = admissionController.text;
    String password = passwordController.text;
    String username = usernameController.text;
    String busroute = STOPS_ids[STOPS.indexOf(dropdownValue2)].toString();
    // String busstop = collegeId[collegeNames.indexOf(dropdownValue1)].toString();

    SharedPreferences sh = await SharedPreferences.getInstance();
    String url = sh.getString('url').toString();
    final urls = Uri.parse(url+'android_register');

    try {
      final response = await http.post(urls, body: {
        'name': uname,
        'email': email,
        'phone': phone,
        'address': address,
        'photo': photo,
        'admission': admission,
        'username': username,
        'password': password,
        'department': department,
        'batch': batch,
        'stopid': busroute,
      });

      if (response.statusCode == 200) {
        String status = jsonDecode(response.body)['status'];
        if (status == 'ok') {
          Fluttertoast.showToast(msg: 'Registration Successful');
          Navigator.push(context, MaterialPageRoute(builder: (context) => const login()));
        } else {
          Fluttertoast.showToast(msg: 'Registration Failed');
        }
      } else {
        Fluttertoast.showToast(msg: 'Network Error');
      }
    } catch (e) {
      Fluttertoast.showToast(msg: e.toString());
    }
  }

  Future<void> _chooseAndUploadImage() async {
    final picker = ImagePicker();
    final pickedImage = await picker.pickImage(source: ImageSource.gallery);

    if (pickedImage != null) {
      setState(() {
        _selectedImage = File(pickedImage.path);
        _encodedImage = base64Encode(_selectedImage!.readAsBytesSync());
        photo = _encodedImage!;
      });
    }
  }

  Future<void> _checkPermissionAndChooseImage() async {
    final PermissionStatus status = await Permission.mediaLibrary.request();
    if (status.isGranted) {
      _chooseAndUploadImage();
    } else {
      showDialog(
        context: context,
        builder: (BuildContext context) => AlertDialog(
          title: const Text('Permission Denied'),
          content: const Text('Please grant permission to choose an image.'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('OK'),
            ),
          ],
        ),
      );
    }
  }

  void getData() async {
    List<int> collegeIdd = [];
    List<String> collegeName = [];
    List<String> STOP = [];

    SharedPreferences sh = await SharedPreferences.getInstance();
    String url = sh.getString('url').toString();
    final urls = Uri.parse(url + 'android_view_bus_route');

    var data = await http.post(urls, body: {});
    var jsondata = json.decode(data.body);
    String status = jsondata['status'];
    print("===================jsondata");
    print("===================jsondata");
    print("===================jsondata");
    print(jsondata);
    if (status == 'ok') {
      var arr = jsondata["data"];
      for (var item in arr) {
        collegeIdd.add(item['id']);
        // collegeName.add(item['id'].toString());
        collegeName.add(item['from1']+"-"+item['to']);
      }
      setState(() {
        collegeId = collegeIdd;
        collegeNames = collegeName;
        dropdownValue1 = collegeNames.first;
      });
    } else {
      Fluttertoast.showToast(msg: 'Failed to load college data');
    }
  }
  void selststop(String value) async {
    List<String> collegeIdd = [];
    List<String> collegeName = [];


    SharedPreferences sh = await SharedPreferences.getInstance();
    String url = sh.getString('url').toString();
    final urls = Uri.parse(url + 'android_view_bus_stop');

    var data = await http.post(urls, body: {"rid":collegeId[collegeNames.indexOf(value)].toString()});
    var jsondata = json.decode(data.body);
    String status = jsondata['status'];
    print("===================jsondata");
    print("===================jsondata");
    print("===================jsondata");
    print(jsondata);
    if (status == 'ok') {
      var arr = jsondata["data"];
      for (var item in arr) {
        collegeIdd.add(item['id'].toString());
        // collegeName.add(item['id'].toString());
        collegeName.add(item['stop']);
      }
      setState(() {
        STOPS_ids = collegeIdd;
        STOPS = collegeName;
        dropdownValue2 = STOPS.first;
      });
    } else {
      Fluttertoast.showToast(msg: 'Failed to load route  data');
    }
  }
}
//
// import 'package:flutter/material.dart';
// import 'dart:convert';
// import 'dart:ui'; // Required for ImageFilter
// import 'package:http/http.dart' as http;
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:permission_handler/permission_handler.dart';
// import 'dart:io';
//
// import 'login.dart'; // Ensure you have a login page
//
// void main() {
//   runApp(const MainApp());
// }
//
// class MainApp extends StatelessWidget {
//   const MainApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       theme: ThemeData.from(
//         colorScheme: ColorScheme.fromSeed(
//           seedColor: const Color.fromRGBO(32, 63, 129, 1.0),
//         ),
//       ),
//       home: const RegMain(),
//     );
//   }
// }
//
// class RegMain extends StatefulWidget {
//   const RegMain({Key? key}) : super(key: key);
//
//   @override
//   State<RegMain> createState() => _RegMainState();
// }
//
// class _RegMainState extends State<RegMain> {
//   TextEditingController nameController = TextEditingController();
//   TextEditingController emailController = TextEditingController();
//   TextEditingController phoneController = TextEditingController();
//   TextEditingController batchController = TextEditingController();
//   TextEditingController addressController = TextEditingController();
//   TextEditingController admissionController = TextEditingController();
//   TextEditingController departmentController = TextEditingController();
//   TextEditingController passwordController = TextEditingController();
//   TextEditingController busrouteController = TextEditingController();
//   TextEditingController usernameController = TextEditingController();
//
//   List<int> collegeId = [];
//   List<String> collegeNames = [];
//   String dropdownValue1 = "";
//   List<String> STOPS = [];
//   List<String> STOPS_ids = [];
//   String dropdownValue2 = "";
//
//   final _formKey = GlobalKey<FormState>();
//
//   bool _obscurePassword = true;
//
//   File? _selectedImage;
//   String? _encodedImage;
//   String photo = '';
//
//   @override
//   void initState() {
//     super.initState();
//     getData();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: Form(
//         key: _formKey,
//         child: Stack(
//           children: [
//             Container(
//               decoration: BoxDecoration(
//                 image: DecorationImage(
//                   image: NetworkImage(
//                       "https://cdn.pixabay.com/photo/2020/05/01/01/15/background-5119198_1280.jpg"),
//                   fit: BoxFit.cover,
//                 ),
//               ),
//               child: BackdropFilter(
//                 filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
//                 child: Container(
//                   color: Colors.white.withOpacity(0.6),
//                 ),
//               ),
//             ),
//             SingleChildScrollView(
//               padding: const EdgeInsets.all(30.0),
//               child: Column(
//                 children: [
//                   _selectedImage != null
//                       ? InkWell(
//                     child: Image.file(
//                       _selectedImage!,
//                       height: 400,
//                     ),
//                     onTap: _checkPermissionAndChooseImage,
//                   )
//                       : InkWell(
//                     onTap: _checkPermissionAndChooseImage,
//                     child: Column(
//                       children: [
//                         Image.network(
//                           'https://cdn.pixabay.com/photo/2017/11/10/05/24/select-2935439_1280.png',
//                           height: 200,
//                           width: 200,
//                         ),
//                         const Text(
//                           'Select Image',
//                           style: TextStyle(color: Colors.cyan),
//                         ),
//                       ],
//                     ),
//                   ),
//                   const SizedBox(height: 20),
//                   _buildTextFormField(
//                       nameController, 'Name', Icons.person_outline),
//                   const SizedBox(height: 10),
//                   _buildTextFormField(emailController, 'Email', Icons.email,
//                       TextInputType.emailAddress),
//                   const SizedBox(height: 10),
//                   _buildTextFormField(phoneController, 'Phone', Icons.phone,
//                       TextInputType.number),
//                   const SizedBox(height: 10),
//                   _buildTextFormField(addressController, 'Address', Icons.place),
//                   const SizedBox(height: 10),
//                   _buildTextFormField(batchController, 'Batch', null),
//                   const SizedBox(height: 10),
//                   _buildTextFormField(departmentController, 'Department', null),
//                   const SizedBox(height: 10),
//                   _buildTextFormField(admissionController, 'Admission', null),
//                   const SizedBox(height: 10),
//                   _buildDropdown(),
//                   const SizedBox(height: 10),
//                   _buildDropdown2(),
//                   const SizedBox(height: 10),
//                   _buildTextFormField(usernameController, 'Username', null),
//                   const SizedBox(height: 10),
//                   _buildPasswordField(),
//                   const SizedBox(height: 20),
//                   ElevatedButton(
//                     style: ElevatedButton.styleFrom(
//                       minimumSize: const Size.fromHeight(50),
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(20),
//                       ),
//                     ),
//                     onPressed: () {
//                       if (_formKey.currentState!.validate()) {
//                         _sendData();
//                       }
//                     },
//                     child: const Text("Sign Up"),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   TextFormField _buildTextFormField(TextEditingController controller,
//       String label, IconData? icon, [TextInputType keyboardType = TextInputType.text]) {
//     return TextFormField(
//       controller: controller,
//       keyboardType: keyboardType,
//       decoration: InputDecoration(
//         labelText: label,
//         prefixIcon: icon != null ? Icon(icon) : null,
//         border: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(10),
//         ),
//         enabledBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(10),
//         ),
//       ),
//       validator: (String? value) {
//         if (value == null || value.isEmpty) {
//           return "Please enter $label.";
//         }
//         return null;
//       },
//     );
//   }
//
//   DropdownButton<String> _buildDropdown() {
//     return DropdownButton<String>(
//       value: dropdownValue1,
//       onChanged: (String? value) {
//         selststop(value!);
//         setState(() {
//           dropdownValue1 = value;
//         });
//       },
//       items: collegeNames.map((String value) {
//         return DropdownMenuItem(
//           value: value,
//           child: Text(value),
//         );
//       }).toList(),
//     );
//   }
//
//   DropdownButton<String> _buildDropdown2() {
//     return DropdownButton<String>(
//       value: dropdownValue2,
//       onChanged: (String? value) {
//         setState(() {
//           dropdownValue2 = value!;
//         });
//       },
//       items: STOPS.map((String value) {
//         return DropdownMenuItem(
//           value: value,
//           child: Text(value),
//         );
//       }).toList(),
//     );
//   }
//
//   TextFormField _buildPasswordField() {
//     return TextFormField(
//       controller: passwordController,
//       obscureText: _obscurePassword,
//       keyboardType: TextInputType.visiblePassword,
//       decoration: InputDecoration(
//         labelText: "Password",
//         prefixIcon: const Icon(Icons.password_outlined),
//         suffixIcon: IconButton(
//           onPressed: () {
//             setState(() {
//               _obscurePassword = !_obscurePassword;
//             });
//           },
//           icon: _obscurePassword
//               ? const Icon(Icons.visibility_outlined)
//               : const Icon(Icons.visibility_off_outlined),
//         ),
//         border: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(10),
//         ),
//         enabledBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(10),
//         ),
//       ),
//       validator: (String? value) {
//         if (value == null || value.length < 8) {
//           return "Please enter New Password (minimum 8 digits).";
//         }
//         return null;
//       },
//     );
//   }
//
//   Future<void> _checkPermissionAndChooseImage() async {
//     final PermissionStatus status = await Permission.mediaLibrary.request();
//     if (status.isGranted) {
//       final picker = ImagePicker();
//       final pickedImage = await picker.pickImage(source: ImageSource.gallery);
//       if (pickedImage != null) {
//         setState(() {
//           _selectedImage = File(pickedImage.path);
//           _encodedImage = base64Encode(_selectedImage!.readAsBytesSync());
//           photo = _encodedImage!;
//         });
//       }
//     } else {
//       showDialog(
//         context: context,
//         builder: (BuildContext context) => AlertDialog(
//           title: const Text('Permission Denied'),
//           content: const Text('Please grant permission to choose an image.'),
//           actions: [
//             TextButton(
//               onPressed: () => Navigator.pop(context),
//               child: const Text('OK'),
//             ),
//           ],
//         ),
//       );
//     }
//   }
//
//   void _sendData() async {
//     SharedPreferences sh = await SharedPreferences.getInstance();
//     String url = sh.getString('url').toString();
//     final urls = Uri.parse(url + 'android_register');
//
//     try {
//       final response = await http.post(urls, body: {
//         'name': nameController.text,
//         'email': emailController.text,
//         'phone': phoneController.text,
//         'address': addressController.text,
//         'photo': photo,
//         'admission': admissionController.text,
//         'username': usernameController.text,
//         'password': passwordController.text,
//         'department': departmentController.text,
//         'batch': batchController.text,
//         'stopid': STOPS_ids[STOPS.indexOf(dropdownValue2)].toString(),
//       });
//
//       if (response.statusCode == 200) {
//         String status = jsonDecode(response.body)['status'];
//         if (status == 'ok') {
//           Fluttertoast.showToast(msg: 'Registration Successful');
//           Navigator.push(context,
//               MaterialPageRoute(builder: (context) => const login()));
//         } else {
//           Fluttertoast.showToast(msg: 'Registration Failed');
//         }
//       } else {
//         Fluttertoast.showToast(msg: 'Network Error');
//       }
//     } catch (e) {
//       Fluttertoast.showToast(msg: e.toString());
//     }
//   }
//
//   void getData() async {
//     List<int> collegeIdd = [];
//     List<String> collegeName = [];
//
//     SharedPreferences sh = await SharedPreferences.getInstance();
//     String url = sh.getString('url').toString();
//     final urls = Uri.parse(url + 'android_view_bus_route');
//
//     var data = await http.post(urls, body: {});
//     var jsondata = json.decode(data.body);
//     String status = jsondata['status'];
//     if (status == 'ok') {
//       var arr = jsondata["data"];
//       for (var item in arr) {
//         collegeIdd.add(item['id']);
//         collegeName.add(item['from1'] + "-" + item['to']);
//       }
//       setState(() {
//         collegeId = collegeIdd;
//         collegeNames = collegeName;
//         dropdownValue1 = collegeNames.first;
//       });
//     } else {
//       Fluttertoast.showToast(msg: 'Failed to load college data');
//     }
//   }
//
//   void selststop(String value) async {
//     List<String> collegeIdd = [];
//     List<String> collegeName = [];
//
//     SharedPreferences sh = await SharedPreferences.getInstance();
//     String url = sh.getString('url').toString();
//     final urls = Uri.parse(url + 'android_view_bus_stop');
//
//     var data = await http.post(urls,
//         body: {"rid": collegeId[collegeNames.indexOf(value)].toString()});
//     var jsondata = json.decode(data.body);
//     String status = jsondata['status'];
//     if (status == 'ok') {
//       var arr = jsondata["data"];
//       for (var item in arr) {
//         collegeIdd.add(item['id'].toString());
//         collegeName.add(item['stop']);
//       }
//       setState(() {
//         STOPS_ids = collegeIdd;
//         STOPS = collegeName;
//         dropdownValue2 = STOPS.first;
//       });
//     } else {
//       Fluttertoast.showToast(msg: 'Failed to load route data');
//     }
//   }
// }
//
