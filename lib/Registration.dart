import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import 'login.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Add Skills and Talents',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Color.fromARGB(255, 18, 82, 98)),
        useMaterial3: true,
      ),
      home: const registration(title: 'Add Skills'),
    );
  }
}

class registration extends StatefulWidget {
  const registration({super.key, required this.title});

  final String title;

  @override
  State<registration> createState() => _registrationState();
}

class _registrationState extends State<registration> {
  final TextEditingController nameController= TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController busrouteController = TextEditingController();
  final TextEditingController departmentController = TextEditingController();
  final TextEditingController batchController = TextEditingController();
  final TextEditingController admissionController = TextEditingController();
  

  final TextEditingController detailsController = TextEditingController();
  // final TextEditingController nameController = TextEditingController();
  File? _image;
  final _formKey = GlobalKey<FormState>();

  // Method to pick an image from the gallery or camera
  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      setState(() {
        _image = File(pickedFile.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        // Navigator.push(context, MaterialPageRoute(builder: (context) => PetShopHomePage()));
        return false;
      },
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          backgroundColor: Colors.white,
          elevation: 0.0,
          leadingWidth: 0.0,
          title: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CircleAvatar(
                backgroundColor: Colors.grey.shade300,
                radius: 20.0,
                child: IconButton(
                  onPressed: () {
                    // Navigator.push(context, MaterialPageRoute(builder: (context) => PetShopHomePage()));
                  },
                  splashRadius: 1.0,
                  icon: const Icon(Icons.arrow_back_ios_new, color: Colors.green, size: 24.0),
                ),
              ),
              Text('Registration'),
              const SizedBox(width: 40.0),
            ],
          ),
        ),
        body: Form(
          key: _formKey,
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  // TextFormField(
                  //   controller: nameController,
                  //   decoration: InputDecoration(
                  //     labelText: " Name",
                  //     prefixIcon: const Icon(Icons.abc_rounded),
                  //     border: OutlineInputBorder(),
                  //   ),
                  //   validator: (value) {
                  //     if (value == null || value.isEmpty) {
                  //       return "Please enter a name.";
                  //     }
                  //     return null;
                  //   },
                  // ),
                  TextFormField(
                    controller: nameController,
                    decoration: InputDecoration(
                      labelText: " name",
                      prefixIcon: const Icon(Icons.account_box_outlined),
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Please enter the name";
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: addressController,
                    decoration: InputDecoration(
                      labelText: "address",
                      prefixIcon: const Icon(Icons.add_location_sharp),
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Please enter address.";
                      }
                      return null;
                    },
                  ),
                  TextFormField(
                    controller: emailController,
                    decoration: InputDecoration(
                      labelText: "email",
                      prefixIcon: const Icon(Icons.email_outlined),
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Please enter email";
                      }
                      return null;
                    },
                  ),
                  TextFormField(
                    controller: phoneController,
                    decoration: InputDecoration(
                      labelText: "phone",
                      prefixIcon: const Icon(Icons.phone_outlined),
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Please enter phone.no";
                      }
                      return null;
                    },
                  ),
                  TextFormField(
                    controller: departmentController,
                    decoration: InputDecoration(
                      labelText: "Department",
                      prefixIcon: const Icon(Icons.class_outlined),
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Please enter the department";
                      }
                      return null;
                    },
                  ),
                  TextFormField(
                    controller: batchController,
                    decoration: InputDecoration(
                      labelText: "Batch",
                      prefixIcon: const Icon(Icons.edit_calendar_outlined),
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Please enter the batch";
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 20),

                  // Image picker button
                  ElevatedButton.icon(
                    onPressed: _pickImage,
                    icon: const Icon(Icons.camera_alt),
                    label: Text(_image == null ? 'Pick an Image' : 'Image Selected'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.lightGreen,
                    ),
                  ),

                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {
                      if (_formKey.currentState!.validate() && _image != null) {
                        _registration();
                      } else {
                        Fluttertoast.showToast(msg: 'Please fill in all fields and select an image');
                      }
                    },
                    child: const Text('Add Post'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.lightGreen,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // Method to send data to the backend
  void _registration() async {
    String details = detailsController.text.trim();
    String name = nameController.text.trim();

    SharedPreferences sh = await SharedPreferences.getInstance();
    String? url = sh.getString('url');
    String? lid = sh.getString('lid');

    if (url == null || lid == null) {
      Fluttertoast.showToast(msg: 'Invalid configuration. Please try again.');
      return;
    }

    final Uri apiUrl = Uri.parse(url + "/add_post");

    try {
      // Prepare the request to send the data and the file
      var request = http.MultipartRequest('POST', apiUrl)
        ..fields['details'] = details
        ..fields['name'] = name
        ..fields['lid'] = lid;

      // Attach the image file if it's selected
      if (_image != null) {
        var file = await http.MultipartFile.fromPath('files', _image!.path);
        request.files.add(file);
      }

      var response = await request.send();

      if (response.statusCode == 200) {
        final responseData = await response.stream.bytesToString();
        var data = jsonDecode(responseData);

        if (data['status'] == 'ok') {
          Fluttertoast.showToast(msg: 'Post Added Successfully');
          nameController.clear();
          detailsController.clear();
          setState(() {
            _image = null;
          });
          Navigator.pop(context); // Returns to the previous screen
        } else {
          Fluttertoast.showToast(msg: 'Error: Post not added.');
        }
      } else {
        Fluttertoast.showToast(msg: 'Server Error: ${response.statusCode}');
      }
    } catch (e) {
      Fluttertoast.showToast(msg: 'Network Error: ${e.toString()}');
    }
  }
}
