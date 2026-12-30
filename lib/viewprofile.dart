import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const ViewProfile());
}

class ViewProfile extends StatelessWidget {
  const ViewProfile({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'View Profile',
      theme: ThemeData(
        primarySwatch: Colors.deepOrange,
      ),
      home: const ViewProfilePage(title: 'Student Profile'),
    );
  }
}

class ViewProfilePage extends StatefulWidget {
  const ViewProfilePage({super.key, required this.title});
  final String title;

  @override
  State<ViewProfilePage> createState() => _ViewProfilePageState();
}

class _ViewProfilePageState extends State<ViewProfilePage> {
  Map<String, dynamic> studentProfile = {};
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchProfile();
  }

  Future<void> fetchProfile() async {
    try {
      final pref = await SharedPreferences.getInstance();
      String? ip = pref.getString("url");
      String? lid = pref.getString("lid");

      if (ip != null && ip.isNotEmpty) {
        String url = ip+"student_view_profile";

        var response = await http.post(Uri.parse(url), body: {
          'lid':lid
        });

        if (response.statusCode == 200) {
          var jsonData = json.decode(response.body);

          if (jsonData['status'] == 'ok') {
            var profile = jsonData['data'];
            setState(() {
              studentProfile = {
                'Name': profile['name'].toString(),
                'Email': profile['email'].toString(),
                'Phone': profile['phone'].toString(),
                'Admissions': profile['admissions'].toString(),
                'Batch': profile['batch'].toString(),
                'Department': profile['department'].toString(),
                'Address': profile['address'].toString(),
                'Bus Route': profile['busroute'].toString(),
              };
              isLoading = false;
            });
          } else {
            print("error");
            throw Exception('Error fetching profile');
          }
        } else {
          print('Server Error: ${response.statusCode}');
          throw Exception('Server Error: ${response.statusCode}');
        }
      } else {
        print('URL is null or empty');
        throw Exception('URL is null or empty');
      }
    } catch (e) {
      print("Error fetching profile: $e");
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "View Profile",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.deepOrange,
        centerTitle: true,
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : studentProfile.isEmpty
          ? const Center(child: Text('No profile data available'))
          : Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: studentProfile.entries.map((entry) {
            return ProfileCard(
              title: entry.key,
              value: entry.value,
            );
          }).toList(),
        ),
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
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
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
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}
