import 'package:digipass/login.dart';
import 'package:flutter/material.dart';

import 'home.dart';
import 'ipset.dart';
import 'login.dart';
import 'Staffhome.dart';

void main() {
  runApp(const buspassmain());
}

class buspassmain extends StatefulWidget {
  const buspassmain({super.key});

  @override
  State<buspassmain> createState() => _buspassmainState();
}

class _buspassmainState extends State<buspassmain> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(primarySwatch: Colors.red),
      home:  ipset(),
    );
  }
}