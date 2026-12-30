//
//
// import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'dart:io';
// import 'package:qr_code_scanner/qr_code_scanner.dart';
// import 'package:http/http.dart' as http;
// import 'dart:convert';
// import 'package:shared_preferences/shared_preferences.dart';
//
// import 'login.dart';
//
// class QRScannerPage extends StatefulWidget {
//   @override
//   _QRScannerPageState createState() => _QRScannerPageState();
// }
//
// class _QRScannerPageState extends State<QRScannerPage> {
//   final GlobalKey qrKey = GlobalKey(debugLabel: 'QR');
//   QRViewController? controller;
//   String scannedData = '';
//   bool isProcessing = false; // To handle loading state
//
//   @override
//   void reassemble() {
//     super.reassemble();
//     if (controller != null) {
//       if (Platform.isAndroid) {
//         controller!.pauseCamera();
//       }
//       controller!.resumeCamera();
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('QR Scanner'),
//         centerTitle: true,
//       ),
//       body: Column(
//         children: [
//           Expanded(
//             flex: 4,
//             child: QRView(
//               key: qrKey,
//               onQRViewCreated: _onQRViewCreated,
//             ),
//           ),
//           Expanded(
//             flex: 1,
//             child: Center(
//               child: isProcessing
//                   ? const CircularProgressIndicator() // Show loading indicator when processing
//                   : Text(
//                 scannedData.isEmpty
//                     ? 'Scan a QR code'
//                     : 'Scanned Data: $scannedData',
//                 textAlign: TextAlign.center,
//                 style: const TextStyle(fontSize: 16),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   void _onQRViewCreated(QRViewController controller) {
//     this.controller = controller;
//     controller.scannedDataStream.listen((scanData) async {
//       setState(() {
//         scannedData = scanData.code ?? '';  // Ensure scannedData is always non-null
//       });
//       controller.pauseCamera(); // Pause after scanning
//       print("Scanned QR Data: ${scanData.code}"); // Debugging line to check QR data
//
//       if (scanData.code != null) {
//         _showScannedDialog(scanData.code ?? 'No data found');
//         await _markAttendance(scanData.code); // Mark attendance after scanning
//       }
//     });
//   }
//
//   Future<void> _markAttendance(String?Id) async {
//     // if (studentId == null) return;
//
//     setState(() {
//       isProcessing = true; // Set loading state to true
//     });
//
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     String url = prefs.getString('url') ?? '';
//     String lid = prefs.getString('lid') ?? '';
//
//     print("Student ID: $Id, Login ID: $lid"); // Debugging line
//
//     final response = await http.post(
//       Uri.parse("$url/staff_mark_attendance"), // Replace with your Django API endpoint
//       headers: {
//         'Content-Type': 'application/json',
//       },
//       body: json.encode({
//         'id': Id,
//         'lid': lid,
//       }),
//     );
//
//     setState(() {
//       isProcessing = false;
//     });
//
//     if (response.statusCode == 200) {
//       _showResultDialog('Attendance marked successfully');
//     } else {
//       final responseData = json.decode(response.body);
//       String errorMessage = responseData['error'] ?? 'Failed to mark attendance';
//       _showResultDialog(errorMessage);
//     }
//   }
//
//
//   void _showResultDialog(String message) {
//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         title: const Text('Result'),
//         content: Text(message),
//         actions: [
//           TextButton(
//             onPressed: () {
//               Navigator.of(context).pop(); // Close dialog
//               controller?.resumeCamera(); // Resume scanning
//             },
//             child: const Text('OK'),
//           ),
//         ],
//       ),
//     );
//   }
//
//   void _showScannedDialog(String data) {
//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         title: const Text('Scanned QR Code'),
//         content: Text(data),  // Ensure data is passed properly
//         actions: [
//           TextButton(
//             onPressed: () {
//               Navigator.of(context).pop(); // Close dialog
//               controller?.resumeCamera(); // Resume scanning
//             },
//             child: const Text('OK'),
//           ),
//         ],
//       ),
//     );
//   }
//
//   @override
//   void dispose() {
//     controller?.dispose();
//     super.dispose();
//   }
// }








//
// import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'dart:io';
// import 'package:qr_code_scanner/qr_code_scanner.dart';
// import 'package:http/http.dart' as http;
// import 'dart:convert';
// import 'package:shared_preferences/shared_preferences.dart';
//
// class QRScannerPage extends StatefulWidget {
//   @override
//   _QRScannerPageState createState() => _QRScannerPageState();
// }
//
// class _QRScannerPageState extends State<QRScannerPage> {
//   final GlobalKey qrKey = GlobalKey(debugLabel: 'QR');
//   QRViewController? controller;
//   String scannedData = '';
//   bool isProcessing = false; // To handle loading state
//
//   @override
//   void reassemble() {
//     super.reassemble();
//     if (controller != null) {
//       if (Platform.isAndroid) {
//         controller!.pauseCamera();
//       }
//       controller!.resumeCamera();
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('QR Scanner'),
//         centerTitle: true,
//       ),
//       body: Column(
//         children: [
//           Expanded(
//             flex: 4,
//             child: QRView(
//               key: qrKey,
//               onQRViewCreated: _onQRViewCreated,
//             ),
//           ),
//           Expanded(
//             flex: 1,
//             child: Center(
//               child: isProcessing
//                   ? const CircularProgressIndicator() // Show loading indicator when processing
//                   : Text(
//                 scannedData.isEmpty
//                     ? 'Scan a QR code'
//                     : 'Scanned Data: $scannedData',
//                 textAlign: TextAlign.center,
//                 style: const TextStyle(fontSize: 16),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   void _onQRViewCreated(QRViewController controller) {
//     this.controller = controller;
//     controller.scannedDataStream.listen((scanData) async {
//       setState(() {
//         scannedData = scanData.code ?? '';  // Ensure scannedData is always non-null
//       });
//       controller.pauseCamera(); // Pause after scanning
//
//       if (scanData.code != null) {
//         print("Scanned QR Data: ${scanData.code}"); // Debugging line to check QR data
//
//         // Show scanned data
//         _showScannedDialog(scanData.code ?? 'No data found');
//
//         // Mark attendance after scanning
//         await _markAttendance(scanData.code);
//       }
//     });
//   }
//
//   Future<void> _markAttendance(String? studentId) async {
//     // Ensure valid student ID
//     print(studentId);
//     print("===========================");
//     print("===========================");
//     print("===========================");
//     if (studentId == null || studentId.isEmpty) {
//       Fluttertoast.showToast(msg: "Invalid student ID", gravity: ToastGravity.CENTER);
//       return;
//     }
//
//     setState(() {
//       isProcessing = true; // Set loading state to true
//     });
//
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     String url = prefs.getString('url') ?? '';
//     String lid = prefs.getString('lid') ?? '';
//
//     // Debugging print statement
//     print("Student ID: $studentId, Login ID: $lid");
//
//     if (url.isEmpty || lid.isEmpty) {
//       Fluttertoast.showToast(msg: "Missing required data", gravity: ToastGravity.CENTER);
//       setState(() {
//         isProcessing = false;
//       });
//       return;
//     }
//
//     final response = await http.post(
//       Uri.parse(url+"staff_mark_attendance"), // Replace with your Django API endpoint
//
//       body:{
//         'id': studentId,
//         'lid': lid,
//       },
//     );
//
//     setState(() {
//       isProcessing = false;
//     });
//
//     if (response.statusCode == 200) {
//       var jsonData = json.decode(response.body);
//       String status = jsonData['status'].toString();
//       if(status=="ok") {
//         _showResultDialog('Attendance marked successfully');
//       }
//       else
//         {
//           _showResultDialog('failed to mark');
//         }
//     }
//    //  if (response.statusCode == 500) {
//    //    Fluttertoast.showToast(
//    //        msg: "Not Payed",
//    //        toastLength: Toast.LENGTH_SHORT, // Toast.LENGTH_SHORT or Toast.LENGTH_LONG
//    //        gravity: ToastGravity.BOTTOM, // Position of the toast
//    //        timeInSecForIosWeb: 1, // Duration for iOS and Web
//    //        backgroundColor: Colors.black, // Background color
//    //        textColor: Colors.white, // Text color
//    //        fontSize: 16.0 // Font size
//    //    );
//    //  }
//    //  else
//    // {
//    //    // final responseData = json.decode(response.body);
//    //    Fluttertoast.showToast(
//    //        msg: "Not Payed",
//    //        toastLength: Toast.LENGTH_SHORT, // Toast.LENGTH_SHORT or Toast.LENGTH_LONG
//    //        gravity: ToastGravity.BOTTOM, // Position of the toast
//    //        timeInSecForIosWeb: 1, // Duration for iOS and Web
//    //        backgroundColor: Colors.black, // Background color
//    //        textColor: Colors.white, // Text color
//    //        fontSize: 16.0 // Font size
//    //    );
//    //    // String errorMessage = responseData['error'] ?? 'Failed to mark attendance';
//    //    // _showResultDialog(errorMessage);
//    //  }
//   }
//
//   // Result dialog to display success or failure
//   void _showResultDialog(String message) {
//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         title: const Text('Result'),
//         content: Text(message),
//         actions: [
//           TextButton(
//             onPressed: () {
//               Navigator.of(context).pop(); // Close dialog
//               controller?.resumeCamera(); // Resume scanning
//             },
//             child: const Text('OK'),
//           ),
//         ],
//       ),
//     );
//   }
//
//
//
//   // Show scanned QR data
//   void _showScannedDialog(String data) {
//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         title: const Text('Scanned QR Code'),
//         content: Text(data),  // Ensure data is passed properly
//         actions: [
//           TextButton(
//             onPressed: () {
//               Navigator.of(context).pop(); // Close dialog
//               controller?.resumeCamera(); // Resume scanning
//             },
//             child: const Text('OK'),
//           ),
//         ],
//       ),
//     );
//   }
//
//   @override
//   void dispose() {
//     controller?.dispose();
//     super.dispose();
//   }
// }




import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'dart:io';
import 'package:qr_code_scanner/qr_code_scanner.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class QRScannerPage extends StatefulWidget {
  @override
  _QRScannerPageState createState() => _QRScannerPageState();
}

class _QRScannerPageState extends State<QRScannerPage> {
  final GlobalKey qrKey = GlobalKey(debugLabel: 'QR');
  QRViewController? controller;
  String scannedData = '';
  bool isProcessing = false;

  @override
  void reassemble() {
    super.reassemble();
    if (Platform.isAndroid) {
      controller?.pauseCamera();
    }
    controller?.resumeCamera();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'QR Scanner',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.blue.shade900,
      ),
      body: Column(
        children: [
          Expanded(
            flex: 4,
            child: QRView(
              key: qrKey,
              overlay: QrScannerOverlayShape(
                borderColor: Colors.white,
                borderRadius: 10,
                borderLength: 30,
                borderWidth: 5,
                cutOutSize: MediaQuery.of(context).size.width * 0.7,
              ),
              onQRViewCreated: _onQRViewCreated,
            ),
          ),
          Expanded(
            flex: 1,
            child: Center(
              child: isProcessing
                  ? const CircularProgressIndicator()
                  : Text(
                scannedData.isEmpty
                    ? 'Scan a QR code'
                    : 'Scanned Data: $scannedData',
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 16),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _onQRViewCreated(QRViewController controller) {
    this.controller = controller;
    controller.scannedDataStream.listen((scanData) async {
      if (isProcessing) return;

      setState(() {
        scannedData = scanData.code ?? '';
      });

      controller.pauseCamera();
      if (scanData.code != null) {
        await _markAttendance(scanData.code!);
      }
    });
  }

  Future<void> _markAttendance(String studentId) async {
    setState(() {
      isProcessing = true;
    });

    SharedPreferences prefs = await SharedPreferences.getInstance();
    String url = prefs.getString('url') ?? '';
    String lid = prefs.getString('lid') ?? '';

    if (url.isEmpty || lid.isEmpty) {
      _showToast("Missing configuration data", isSuccess: false);
      setState(() {
        isProcessing = false;
      });
      return;
    }

    try {
      final response = await http.post(
        Uri.parse(url + "staff_mark_attendance"),
        body: {'id': studentId, 'lid': lid},
      );

      if (response.statusCode == 200) {
        var jsonData = json.decode(response.body);
        String status = jsonData['status'].toString();
        if (status == "ok") {
          _showToast("Attendance marked successfully", isSuccess: true);
        } else {
          _showToast("Failed to mark attendance", isSuccess: false);
        }
      } else {
        _showToast("Server error. Try again later.", isSuccess: false);
      }
    } catch (e) {
      _showToast("Error: $e", isSuccess: false);
    } finally {
      setState(() {
        isProcessing = false;
      });
      controller?.resumeCamera();
    }
  }

  void _showToast(String message, {required bool isSuccess}) {
    Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_LONG,
      gravity: ToastGravity.BOTTOM,
      backgroundColor: isSuccess ? Colors.green : Colors.red,
      textColor: Colors.white,
      fontSize: 16.0,
    );
  }

  @override
  void dispose() {
    controller?.dispose();
    super.dispose();
  }
}
