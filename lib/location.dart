

import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Location Fetching App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const LocationPage(),
    );
  }
}

class LocationPage extends StatefulWidget {
  const LocationPage({Key? key}) : super(key: key);

  @override
  _LocationPageState createState() => _LocationPageState();
}

class _LocationPageState extends State<LocationPage> {
  String _currentLocation = "Press the button to get the location";
  double? _latitude;
  double? _longitude;
  String _weatherInfo = "Weather info will appear here";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Current Location'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text(
              _currentLocation,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 20),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _getCurrentLocation,
              child: const Text('Get Current Location'),
            ),
            const SizedBox(height: 20),
            Text(
              _weatherInfo,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _getCurrentLocation() async {
    LocationPermission permission = await Geolocator.checkPermission();

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        setState(() {
          _currentLocation = 'Location permissions are denied';
        });
        return;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      setState(() {
        _currentLocation = 'Location permissions are permanently denied, we cannot request permissions.';
      });
      return;
    }

    // Fetch the current location
    Position position = await Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.high);
    _latitude = position.latitude;
    _longitude = position.longitude;

    setState(() {
      _currentLocation = 'Latitude: $_latitude, Longitude: $_longitude';
    });

    // Send the location data to Django server
    await _fetchWeatherData(_latitude!, _longitude!);
  }

  Future<void> _fetchWeatherData(double latitude, double longitude) async {
    SharedPreferences sh = await SharedPreferences.getInstance();
    String urls = sh.getString('url').toString();

    final url = Uri.parse('$urls/get_weather');
    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'latitude': latitude, 'longitude': longitude}),
    );

    if (response.statusCode == 200) {
      final weatherData = jsonDecode(response.body);

      // Extract the weather data
      final temperature = weatherData['data'][0]['temp'];
      final description = weatherData['data'][0]['weather']['description'];
      final humidity = weatherData['data'][0]['rh']; // assuming 'rh' represents humidity
      final windSpeed = weatherData['data'][0]['wind_spd'];
      final datetime = weatherData['data'][0]['datetime'];

      setState(() {
        _weatherInfo = 'Temperature: $temperature°C\n'
            'Description: $description\n'
            'Humidity: $humidity%\n'
            'Wind Speed: $windSpeed m/s\n'
            'Datetime: $datetime';
      });
    } else {
      setState(() {
        _weatherInfo = 'Failed to fetch weather data';
      });
    }
  }
}
