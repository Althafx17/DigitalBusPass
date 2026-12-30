// import 'dart:convert';
// import 'package:digipass/home.dart';
// import 'package:flutter/material.dart';
// import 'package:razorpay_flutter/razorpay_flutter.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
//
// class PaymentScreen extends StatefulWidget {
//   @override
//   _PaymentScreenState createState() => _PaymentScreenState();
// }
//
// class _PaymentScreenState extends State<PaymentScreen> {
//   late Razorpay _razorpay;
//   TextEditingController _amountController = TextEditingController();
//   late SharedPreferences sh;
//   String selectedPackage = "20";  // Default to 20-day package
//
//   @override
//   void initState() {
//     super.initState();
//
//     // Initialize Razorpay
//     _razorpay = Razorpay();
//     _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, _handlePaymentSuccess);
//     _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, _handlePaymentError);
//     _razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, _handleExternalWallet);
//     initSharedPreferences();
//   }
//
//   @override
//   void dispose() {
//     // Dispose Razorpay when the widget is disposed
//     _razorpay.clear();
//     super.dispose();
//   }
//
//   void _handlePaymentSuccess(PaymentSuccessResponse response) {
//     print("Payment Success: ${response.paymentId}");
//     // Handle success scenario here
//   }
//
//   void _handlePaymentError(PaymentFailureResponse response) {
//     print("Payment Error: ${response.message}");
//     // Handle error scenario here
//   }
//
//   void _handleExternalWallet(ExternalWalletResponse response) {
//     print("External Wallet: ${response.walletName}");
//     // Handle external wallet scenario here
//   }
//
//   void _openCheckout() {
//     try {
//       int amount = int.parse(_amountController.text) * 100; // Amount in paise
//       var options = {
//         'key': 'rzp_test_edrzdb8Gbx5U5M',
//         'amount': amount,
//         'name': 'Flutter Razorpay Demo',
//         'description': 'Test Payment',
//         'prefill': {'contact': '7736216088', 'email': 'saifullacm2003@gmail.com'},
//         'external': {
//           'wallets': ['paytm'] // Add the wallets you want to support
//         }
//       };
//
//       _razorpay.open(options);
//     } catch (e) {
//       print("Error in opening Razorpay: $e");
//     }
//   }
//
//   Future<void> initSharedPreferences() async {
//     sh = await SharedPreferences.getInstance();
//     setState(() {
//       _amountController.text = sh.getString("fee") ?? "0";
//     });
//   }
//
//   void _updateAmount() {
//     setState(() {
//       // Set amount based on selected package
//       if (selectedPackage == "20") {
//         int fee = int.parse(sh.getString("fee") ?? "0");
//         _amountController.text = (20 * fee).toString();
//       } else if (selectedPackage == "40") {
//         int fee = int.parse(sh.getString("fee") ?? "0");
//         _amountController.text = (40 * fee).toString();
//       }
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Razorpay Demo'),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             DropdownButton<String>(
//               value: selectedPackage,
//               items: [
//                 DropdownMenuItem(
//                   child: Text("20 Days"),
//                   value: "20",
//                 ),
//                 DropdownMenuItem(
//                   child: Text("40 Days"),
//                   value: "40",
//                 ),
//               ],
//               onChanged: (value) {
//                 setState(() {
//                   selectedPackage = value!;
//                   _updateAmount();  // Update amount based on selection
//                 });
//               },
//             ),
//             SizedBox(height: 20.0),
//             TextField(
//               controller: _amountController,
//               keyboardType: TextInputType.number,
//               decoration: InputDecoration(labelText: 'Enter Amount'),
//               readOnly: true, // Makes amount field non-editable
//             ),
//             SizedBox(height: 20.0),
//             ElevatedButton(
//               onPressed:() async {
//                 final sh = await SharedPreferences.getInstance();
//                 String amount = _amountController.text.toString();
//                 String url = sh.getString("url").toString();
//                 String bid = sh.getString("bid").toString();
//                 String lid = sh.getString("lid").toString();
//
//                 var data = await http.post(
//                     Uri.parse(url + "sendpayment"),
//                     body: {
//                       'bid': bid,
//                       'lid': lid,
//                       'amt': amount,
//                     }
//                 );
//
//                 var jsonData = json.decode(data.body);
//                 String status = jsonData['task'].toString();
//                 if (status == "ok") {
//                   _openCheckout();
//                   Navigator.push(context, MaterialPageRoute(builder: (context) => UserHome()));
//                 } else {
//                   print("error");
//                 }
//               },
//               child: Text('Pay Now'),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
// import 'dart:convert';
// import 'package:digipass/home.dart';
// import 'package:flutter/material.dart';
// import 'package:razorpay_flutter/razorpay_flutter.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
//
// class PaymentScreen extends StatefulWidget {
//   @override
//   _PaymentScreenState createState() => _PaymentScreenState();
// }
//
// class _PaymentScreenState extends State<PaymentScreen> {
//   late Razorpay _razorpay;
//   TextEditingController _amountController = TextEditingController();
//   late SharedPreferences sh;
//   String selectedPackage = "20"; // Default to 20-day package
//
//   @override
//   void initState() {
//     super.initState();
//     // Initialize Razorpay
//     _razorpay = Razorpay();
//     _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, _handlePaymentSuccess);
//     _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, _handlePaymentError);
//     _razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, _handleExternalWallet);
//     initSharedPreferences();
//   }
//
//   @override
//   void dispose() {
//     // Dispose Razorpay when the widget is disposed
//     _razorpay.clear();
//     super.dispose();
//   }
//
//   void _handlePaymentSuccess(PaymentSuccessResponse response) {
//     print("Payment Success: ${response.paymentId}");
//     // Handle success scenario here
//   }
//
//   void _handlePaymentError(PaymentFailureResponse response) {
//     print("Payment Error: ${response.message}");
//     // Handle error scenario here
//   }
//
//   void _handleExternalWallet(ExternalWalletResponse response) {
//     print("External Wallet: ${response.walletName}");
//     // Handle external wallet scenario here
//   }
//
//   void _openCheckout() {
//     try {
//       int amount = int.parse(_amountController.text) * 100; // Amount in paise
//       var options = {
//         'key': 'rzp_test_edrzdb8Gbx5U5M',
//         'amount': amount,
//         'name': 'Flutter Razorpay Demo',
//         'description': 'Test Payment',
//         'prefill': {
//           'contact': '7736216088',
//           'email': 'saifullacm2003@gmail.com',
//         },
//         'external': {
//           'wallets': ['paytm'], // Add the wallets you want to support
//         }
//       };
//
//       _razorpay.open(options);
//     } catch (e) {
//       print("Error in opening Razorpay: $e");
//     }
//   }
//
//   Future<void> initSharedPreferences() async {
//     sh = await SharedPreferences.getInstance();
//     setState(() {
//       _amountController.text = sh.getString("fee") ?? "0";
//     });
//   }
//
//   void _updateAmount() {
//     setState(() {
//       // Set amount based on selected package
//       if (selectedPackage == "20") {
//         int fee = int.parse(sh.getString("fee") ?? "0");
//         _amountController.text = (20 * fee).toString();
//       } else if (selectedPackage == "40") {
//         int fee = int.parse(sh.getString("fee") ?? "0");
//         _amountController.text = (40 * fee).toString();
//       }
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text(
//           'Payment',
//           style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
//         ),
//         backgroundColor: Colors.blue,
//         centerTitle: true,
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Center(
//           child: Card(
//             elevation: 8,
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(20),
//             ),
//             child: Padding(
//               padding: const EdgeInsets.all(24.0),
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   const Text(
//                     "Choose Your Package",
//                     style: TextStyle(
//                       fontSize: 20,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.black87,
//                     ),
//                   ),
//                   const SizedBox(height: 20),
//                   DropdownButtonFormField<String>(
//                     value: selectedPackage,
//                     decoration: InputDecoration(
//                       border: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(10),
//                       ),
//                       filled: true,
//                       fillColor: Colors.grey[200],
//                     ),
//                     items: const [
//                       DropdownMenuItem(
//                         child: Text("20 Days"),
//                         value: "20",
//                       ),
//                       DropdownMenuItem(
//                         child: Text("40 Days"),
//                         value: "40",
//                       ),
//                     ],
//                     onChanged: (value) {
//                       setState(() {
//                         selectedPackage = value!;
//                         _updateAmount(); // Update amount based on selection
//                       });
//                     },
//                   ),
//                   const SizedBox(height: 20),
//                   TextField(
//                     controller: _amountController,
//                     keyboardType: TextInputType.number,
//                     decoration: InputDecoration(
//                       labelText: 'Amount',
//                       border: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(10),
//                       ),
//                       filled: true,
//                       fillColor: Colors.grey[200],
//                     ),
//                     readOnly: true, // Makes amount field non-editable
//                   ),
//                   const SizedBox(height: 30),
//                   ElevatedButton(
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: Colors.deepOrange,
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(12),
//                       ),
//                       padding: const EdgeInsets.symmetric(
//                         horizontal: 40,
//                         vertical: 16,
//                       ),
//                     ),
//                     onPressed: () async {
//                       final sh = await SharedPreferences.getInstance();
//                       String amount = _amountController.text.toString();
//                       String url = sh.getString("url").toString();
//                       String bid = sh.getString("bid").toString();
//                       String lid = sh.getString("lid").toString();
//
//                       var data = await http.post(
//                         Uri.parse(url + "sendpayment"),
//                         body: {
//                           'bid': bid,
//                           'lid': lid,
//                           'amt': amount,
//                         },
//                       );
//
//                       var jsonData = json.decode(data.body);
//                       String status = jsonData['task'].toString();
//                       if (status == "ok") {
//                         _openCheckout();
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(builder: (context) => UserHome()),
//                         );
//                       } else {
//                         print("error");
//                       }
//                     },
//                     child: const Text(
//                       'Pay Now',
//                       style: TextStyle(fontSize: 18, color: Colors.white),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
// import 'dart:convert';
// import 'package:digipass/home.dart';
// import 'package:flutter/material.dart';
// import 'package:razorpay_flutter/razorpay_flutter.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
//
// class PaymentScreen extends StatefulWidget {
//   @override
//   _PaymentScreenState createState() => _PaymentScreenState();
// }
//
// class _PaymentScreenState extends State<PaymentScreen> {
//   late Razorpay _razorpay;
//   TextEditingController _amountController = TextEditingController();
//   late SharedPreferences sh;
//   String selectedPackage = "20"; // Default to 20-day package
//
//   @override
//   void initState() {
//     super.initState();
//     // Initialize Razorpay
//     _razorpay = Razorpay();
//     _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, _handlePaymentSuccess);
//     _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, _handlePaymentError);
//     _razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, _handleExternalWallet);
//     initSharedPreferences();
//   }
//
//   @override
//   void dispose() {
//     // Dispose Razorpay when the widget is disposed
//     _razorpay.clear();
//     super.dispose();
//   }
//
//   void _handlePaymentSuccess(PaymentSuccessResponse response) {
//     print("Payment Success: \${response.paymentId}");
//     // Handle success scenario here
//   }
//
//   void _handlePaymentError(PaymentFailureResponse response) {
//     print("Payment Error: \${response.message}");
//     // Handle error scenario here
//   }
//
//   void _handleExternalWallet(ExternalWalletResponse response) {
//     print("External Wallet: \${response.walletName}");
//     // Handle external wallet scenario here
//   }
//
//   void _openCheckout() {
//     try {
//       int amount = int.parse(_amountController.text) * 100; // Amount in paise
//       var options = {
//         'key': 'rzp_test_edrzdb8Gbx5U5M',
//         'amount': amount,
//         'name': 'Flutter Razorpay Demo',
//         'description': 'Test Payment',
//         'prefill': {
//           'contact': '7736216088',
//           'email': 'saifullacm2003@gmail.com',
//         },
//         'external': {
//           'wallets': ['paytm'], // Add the wallets you want to support
//         }
//       };
//
//       _razorpay.open(options);
//     } catch (e) {
//       print("Error in opening Razorpay: $e");
//     }
//   }
//
//   Future<void> initSharedPreferences() async {
//     sh = await SharedPreferences.getInstance();
//     setState(() {
//       _amountController.text = sh.getString("fee") ?? "0";
//     });
//   }
//
//   void _updateAmount() {
//     setState(() {
//       // Set amount based on selected package
//       if (selectedPackage == "20") {
//         int fee = int.parse(sh.getString("fee") ?? "0");
//         _amountController.text = (20 * fee).toString();
//       } else if (selectedPackage == "40") {
//         int fee = int.parse(sh.getString("fee") ?? "0");
//         _amountController.text = (40 * fee).toString();
//       }
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text(
//           'Payment',
//           style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
//         ),
//         backgroundColor: Colors.blue,
//         centerTitle: true,
//       ),
//       body: Container(
//         color: Colors.lightBlue[50], // Set background color to light blue
//         padding: const EdgeInsets.all(16.0),
//         child: Center(
//           child: Card(
//             elevation: 8,
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(20),
//             ),
//             child: Padding(
//               padding: const EdgeInsets.all(24.0),
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   const Text(
//                     "Choose Your Package",
//                     style: TextStyle(
//                       fontSize: 20,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.black87,
//                     ),
//                   ),
//                   const SizedBox(height: 20),
//                   DropdownButtonFormField<String>(
//                     value: selectedPackage,
//                     decoration: InputDecoration(
//                       border: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(10),
//                       ),
//                       filled: true,
//                       fillColor: Colors.grey[200],
//                     ),
//                     items: const [
//                       DropdownMenuItem(
//                         child: Text("20 Days"),
//                         value: "20",
//                       ),
//                       DropdownMenuItem(
//                         child: Text("40 Days"),
//                         value: "40",
//                       ),
//                     ],
//                     onChanged: (value) {
//                       setState(() {
//                         selectedPackage = value!;
//                         _updateAmount(); // Update amount based on selection
//                       });
//                     },
//                   ),
//                   const SizedBox(height: 20),
//                   TextField(
//                     controller: _amountController,
//                     keyboardType: TextInputType.number,
//                     decoration: InputDecoration(
//                       labelText: 'Amount',
//                       border: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(10),
//                       ),
//                       filled: true,
//                       fillColor: Colors.grey[200],
//                     ),
//                     readOnly: true, // Makes amount field non-editable
//                   ),
//                   const SizedBox(height: 30),
//                   ElevatedButton(
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: Colors.black, // Changed button color to black
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(12),
//                       ),
//                       padding: const EdgeInsets.symmetric(
//                         horizontal: 40,
//                         vertical: 16,
//                       ),
//                     ),
//                     onPressed: () async {
//                       final sh = await SharedPreferences.getInstance();
//                       String amount = _amountController.text.toString();
//                       String url = sh.getString("url").toString();
//                       String bid = sh.getString("bid").toString();
//                       String lid = sh.getString("lid").toString();
//
//                       var data = await http.post(
//                         Uri.parse(url + "sendpayment"),
//                         body: {
//                           'bid': bid,
//                           'lid': lid,
//                           'amt': amount,
//                         },
//                       );
//
//                       var jsonData = json.decode(data.body);
//                       String status = jsonData['task'].toString();
//                       if (status == "ok") {
//                         _openCheckout();
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(builder: (context) => UserHome()),
//                         );
//                       } else {
//                         print("error");
//                       }
//                     },
//                     child: const Text(
//                       'Pay Now',
//                       style: TextStyle(fontSize: 18, color: Colors.white),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

// import 'dart:convert';
// import 'package:digipass/home.dart';
// import 'package:flutter/material.dart';
// import 'package:razorpay_flutter/razorpay_flutter.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
//
// class PaymentScreen extends StatefulWidget {
//   @override
//   _PaymentScreenState createState() => _PaymentScreenState();
// }
//
// class _PaymentScreenState extends State<PaymentScreen> {
//   late Razorpay _razorpay;
//   TextEditingController _amountController = TextEditingController();
//   late SharedPreferences sh;
//   String selectedPackage = "20"; // Default to 20-day package
//
//   @override
//   void initState() {
//     super.initState();
//     // Initialize Razorpay
//     _razorpay = Razorpay();
//     _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, _handlePaymentSuccess);
//     _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, _handlePaymentError);
//     _razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, _handleExternalWallet);
//     initSharedPreferences();
//   }
//
//   @override
//   void dispose() {
//     // Dispose Razorpay when the widget is disposed
//     _razorpay.clear();
//     super.dispose();
//   }
//
//   void _handlePaymentSuccess(PaymentSuccessResponse response) {
//     print("Payment Success: \${response.paymentId}");
//     // Handle success scenario here
//   }
//
//   void _handlePaymentError(PaymentFailureResponse response) {
//     print("Payment Error: \${response.message}");
//     // Handle error scenario here
//   }
//
//   void _handleExternalWallet(ExternalWalletResponse response) {
//     print("External Wallet: \${response.walletName}");
//     // Handle external wallet scenario here
//   }
//
//   void _openCheckout() {
//     try {
//       int amount = int.parse(_amountController.text) * 100; // Amount in paise
//       var options = {
//         'key': 'rzp_test_edrzdb8Gbx5U5M',
//         'amount': amount,
//         'name': 'Flutter Razorpay Demo',
//         'description': 'Test Payment',
//         'prefill': {
//           'contact': '7736216088',
//           'email': 'saifullacm2003@gmail.com',
//         },
//         'external': {
//           'wallets': ['paytm'], // Add the wallets you want to support
//         }
//       };
//
//       _razorpay.open(options);
//     } catch (e) {
//       print("Error in opening Razorpay: $e");
//     }
//   }
//
//   Future<void> initSharedPreferences() async {
//     sh = await SharedPreferences.getInstance();
//     setState(() {
//       _amountController.text = sh.getString("fee") ?? "0";
//     });
//   }
//
//   void _updateAmount() {
//     setState(() {
//       // Set amount based on selected package
//       if (selectedPackage == "20") {
//         int fee = int.parse(sh.getString("fee") ?? "0");
//         _amountController.text = (20 * fee).toString();
//       } else if (selectedPackage == "40") {
//         int fee = int.parse(sh.getString("fee") ?? "0");
//         _amountController.text = (40 * fee).toString();
//       }
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text(
//           'Payment',
//           style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
//         ),
//         backgroundColor: Colors.blue,
//         centerTitle: true,
//       ),
//       body: Container(
//         color: Colors.lightBlue[50], // Set background color to light blue
//         padding: const EdgeInsets.all(16.0),
//         child: Center(
//           child: Card(
//             elevation: 8,
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(20),
//             ),
//             child: Container(
//               color: Colors.blue, // Set the container's background color to blue
//               padding: const EdgeInsets.all(24.0),
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   const Text(
//                     "Choose Your Package",
//                     style: TextStyle(
//                       fontSize: 20,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.white, // Adjust text color for contrast
//                     ),
//                   ),
//                   const SizedBox(height: 20),
//                   DropdownButtonFormField<String>(
//                     value: selectedPackage,
//                     decoration: InputDecoration(
//                       border: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(10),
//                       ),
//                       filled: true,
//                       fillColor: Colors.grey[200],
//                     ),
//                     items: const [
//                       DropdownMenuItem(
//                         child: Text("20 Days"),
//                         value: "20",
//                       ),
//                       DropdownMenuItem(
//                         child: Text("40 Days"),
//                         value: "40",
//                       ),
//                     ],
//                     onChanged: (value) {
//                       setState(() {
//                         selectedPackage = value!;
//                         _updateAmount(); // Update amount based on selection
//                       });
//                     },
//                   ),
//                   const SizedBox(height: 20),
//                   TextField(
//                     controller: _amountController,
//                     keyboardType: TextInputType.number,
//                     decoration: InputDecoration(
//                       labelText: 'Amount',
//                       border: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(10),
//                       ),
//                       filled: true,
//                       fillColor: Colors.grey[200],
//                     ),
//                     readOnly: true, // Makes amount field non-editable
//                   ),
//                   const SizedBox(height: 30),
//                   ElevatedButton(
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: Colors.black, // Changed button color to black
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(12),
//                       ),
//                       padding: const EdgeInsets.symmetric(
//                         horizontal: 40,
//                         vertical: 16,
//                       ),
//                     ),
//                     onPressed: () async {
//                       final sh = await SharedPreferences.getInstance();
//                       String amount = _amountController.text.toString();
//                       String url = sh.getString("url").toString();
//                       String bid = sh.getString("bid").toString();
//                       String lid = sh.getString("lid").toString();
//
//                       var data = await http.post(
//                         Uri.parse(url + "sendpayment"),
//                         body: {
//                           'bid': bid,
//                           'lid': lid,
//                           'amt': amount,
//                         },
//                       );
//
//                       var jsonData = json.decode(data.body);
//                       String status = jsonData['task'].toString();
//                       if (status == "ok") {
//                         _openCheckout();
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(builder: (context) => UserHome()),
//                         );
//                       } else {
//                         print("error");
//                       }
//                     },
//                     child: const Text(
//                       'Pay Now',
//                       style: TextStyle(fontSize: 18, color: Colors.white),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
import 'dart:convert';
import 'package:digipass/home.dart';
import 'package:flutter/material.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

class PaymentScreen extends StatefulWidget {
  @override
  _PaymentScreenState createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  late Razorpay _razorpay;
  TextEditingController _amountController = TextEditingController();
  late SharedPreferences sh;
  String selectedPackage = "20"; // Default to 20-day package

  @override
  void initState() {
    super.initState();
    // Initialize Razorpay
    _razorpay = Razorpay();
    _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, _handlePaymentSuccess);
    _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, _handlePaymentError);
    _razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, _handleExternalWallet);
    initSharedPreferences();
  }

  @override
  void dispose() {
    // Dispose Razorpay when the widget is disposed
    _razorpay.clear();
    super.dispose();
  }

  void _handlePaymentSuccess(PaymentSuccessResponse response) {
    print("Payment Success: \${response.paymentId}");
    // Handle success scenario here
  }

  void _handlePaymentError(PaymentFailureResponse response) {
    print("Payment Error: \${response.message}");
    // Handle error scenario here
  }

  void _handleExternalWallet(ExternalWalletResponse response) {
    print("External Wallet: \${response.walletName}");
    // Handle external wallet scenario here
  }

  void _openCheckout() {
    try {
      int amount = int.parse(_amountController.text) * 100; // Amount in paise
      var options = {
        'key': 'rzp_test_edrzdb8Gbx5U5M',
        'amount': amount,
        'name': 'Flutter Razorpay Demo',
        'description': 'Test Payment',
        'prefill': {
          'contact': '7736216088',
          'email': 'saifullacm2003@gmail.com',
        },
        'external': {
          'wallets': ['paytm'], // Add the wallets you want to support
        }
      };

      _razorpay.open(options);
    } catch (e) {
      print("Error in opening Razorpay: $e");
    }
  }

  Future<void> initSharedPreferences() async {
    sh = await SharedPreferences.getInstance();
    setState(() {
      _amountController.text = sh.getString("fee") ?? "0";
    });
  }

  void _updateAmount() {
    setState(() {
      // Set amount based on selected package
      if (selectedPackage == "20") {
        int fee = int.parse(sh.getString("fee") ?? "0");
        _amountController.text = (20 * fee).toString();
      } else if (selectedPackage == "40") {
        int fee = int.parse(sh.getString("fee") ?? "0");
        _amountController.text = (40 * fee).toString();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Payment',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: Colors.blue,
        centerTitle: true,
      ),
      body: Container(
        color: Colors.grey[200], // Set background color to light blue
        padding: const EdgeInsets.all(16.0),
        child: Center(
          child: Card(
            elevation: 8,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.blue[700], // Set the container's background color to blue
                borderRadius: BorderRadius.circular(20), // Maintain previous radius
              ),
              padding: const EdgeInsets.all(24.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    "Choose Your Package",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.black, // Adjust text color for contrast
                    ),
                  ),
                  const SizedBox(height: 20),
                  DropdownButtonFormField<String>(
                    value: selectedPackage,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      filled: true,
                      fillColor: Colors.white,
                    ),
                    items: const [
                      DropdownMenuItem(
                        child: Text("20 Days"),
                        value: "20",
                      ),
                      DropdownMenuItem(
                        child: Text("40 Days"),
                        value: "40",
                      ),
                    ],
                    onChanged: (value) {
                      setState(() {
                        selectedPackage = value!;
                        _updateAmount(); // Update amount based on selection
                      });
                    },
                  ),
                  const SizedBox(height: 20),
                  TextField(
                    controller: _amountController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: 'Amount',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      filled: true,
                      fillColor: Colors.white,
                    ),
                    readOnly: true, // Makes amount field non-editable
                  ),
                  const SizedBox(height: 30),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black, // Changed button color to black
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 40,
                        vertical: 16,
                      ),
                    ),
                    onPressed: () async {
                      final sh = await SharedPreferences.getInstance();
                      String amount = _amountController.text.toString();
                      String url = sh.getString("url").toString();
                      String bid = sh.getString("bid").toString();
                      String lid = sh.getString("lid").toString();

                      var data = await http.post(
                        Uri.parse(url + "sendpayment"),
                        body: {
                          'bid': bid,
                          'lid': lid,
                          'amt': amount,
                        },
                      );

                      var jsonData = json.decode(data.body);
                      String status = jsonData['task'].toString();
                      if (status == "ok") {
                        _openCheckout();
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => UserHome()),
                        );
                      }
                      else if(status =='notok')
    {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('                                       Already payed.'),
          backgroundColor: Colors.red,
        ),
      );

    }

                      else {
                        print("error");
                      }
                    },
                    child: const Text(
                      'Pay Now',
                      style: TextStyle(fontSize: 18, color: Colors.white),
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
}

