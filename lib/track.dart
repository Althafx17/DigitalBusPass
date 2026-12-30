import 'dart:convert';

import 'package:flutter/material.dart';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:http/http.dart' as http;
import 'package:url_launcher/url_launcher.dart';

import 'home.dart';


class track extends StatefulWidget {
  const track({super.key});

  @override
  State<track> createState() => _trackState();
}


class _trackState extends State<track> {
  List<String> id_ = <String>[];
  List<String> latitude_ = <String>[];
  List<String> longitude_ = <String>[];
  List<String> BUSSSTAFF_ = <String>[];


  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    viewdata();
  }
  void viewdata()async{
    List<String> id = <String>[];
    List<String> latitude = <String>[];
    List<String> longitude = <String>[];
    List<String> BUSSSTAFF = <String>[];


    try {
      final pref=await SharedPreferences.getInstance();

      String ip= pref.getString("url").toString();
      // String lid= pref.getString("lid").toString();

      String url=ip+"stud_view_map";
      print(url);
      var data = await http.post(Uri.parse(url), body: {
        'lid':pref.getString("lid").toString()
      });

      var jsondata = json.decode(data.body);
      String status = jsondata['status'];

      var arr = jsondata["data"];

      print(arr);

      print(arr.length);

      // List<String> schid_ = <String>[];
      // List<String> Name_ = <String>[];
      // List<String> type_ = <String>[];

      for (int i = 0; i < arr.length; i++) {

        id.add(arr[i]['id'].toString());
latitude.add(arr[i]['latitude'].toString());
        longitude.add(arr[i]['longitude'].toString());
        BUSSSTAFF.add(arr[i]['BUSSSTAFF'].toString());


      }
      setState(() {
        id_ = id;
        latitude_= latitude;
        longitude_ = longitude;
        BUSSSTAFF_ = BUSSSTAFF;


      });
      print(status);
    } catch (e) {
      print("Error ------------------- " + e.toString());
      //there is error during converting file image to base64 encoding.
    }
  }


  void uodate_status()async{
    final sh = await SharedPreferences.getInstance();

    String url = sh.getString("url").toString();
    print(url);
    try {
      print("started");
      var data = await http.post(
        Uri.parse(url + "em_update_user_request"),
        body: {
          'lid': sh.getString("lid"),
        },
      );
      var jasondata = jsonDecode(data.body);
      String status = jasondata['status'].toString();

      if (status == "ok") {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Updated"),
            duration: Duration(seconds: 4),
          ),

        );
        Navigator.push(context,MaterialPageRoute(builder: (context) => track()));



      }


      else {
        // Show an error message for invalid username or password
        showDialog(
          context: context,
          builder: (context) {
            return AlertDialog(
              title: Text('updation Failed'),
              content: Text(
                  'Failed'),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  child: Text('OK'),
                ),
              ],
            );
          },
        );
      }
    }
    catch(e)
    {
      print(e);
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Location"),
      ),
      body:  ListView.builder(
        itemCount: id_.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: Card(
              elevation: 5,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10.0),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.person, color: Colors.blue, size: 24),
                        SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            "Bus Number: ${BUSSSTAFF_[index]}",
                            style: Theme.of(context).textTheme.headline6,
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 16),
                    Row(
                      children: [
                        SizedBox(width: 10),
                        Flexible(flex: 2, fit: FlexFit.loose, child: Row(children: [Text("Location:")])),
                        Flexible(
                          flex: 3,
                          fit: FlexFit.loose,
                          child: GestureDetector(
                            onTap: () async {
                              print("url-------------------------------------");
                              Fluttertoast.showToast(msg: "--------ooooo"+latitude_[index]);
                              // Open a map or URL with latitude and longitude
                              String lat = latitude_[index];
                              String lon = longitude_[index];
                              Uri googleMapsUrl = Uri.parse('https://www.google.com/maps/search/?api=1&query=$lat,$lon');

                              if (await canLaunchUrl(googleMapsUrl)) {
                              await launchUrl(googleMapsUrl, mode: LaunchMode.externalApplication);  // Use external app if possible
                              } else {
                              throw 'Could not launch $googleMapsUrl';
                              }
                            },
                            child: Text(
                              "${latitude_[index]}, ${longitude_[index]}",
                              style: TextStyle(color: Colors.blue, decoration: TextDecoration.underline),
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 16),

                  ],
                ),
              ),
            ), 
          );
        },
      ),
    );
  }

}
