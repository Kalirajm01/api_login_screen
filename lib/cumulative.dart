// import 'package:flutter/foundation.dart';
// import 'package:flutter/material.dart';
// import 'dart:convert';
// import 'package:http/http.dart' as http;
//
// void main() => runApp(const MyApp());
//
// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'API Login Screen',
//       theme: ThemeData(
//         primarySwatch: Colors.blue,
//       ),
//       home: const LoginScreen(),
//     );
//   }
// }
//
// class LoginScreen extends StatefulWidget {
//   const LoginScreen({super.key});
//
//   @override
//   // ignore: library_private_types_in_public_api
//   _LoginScreenState createState() => _LoginScreenState();
// }
//
// class _LoginScreenState extends State<LoginScreen> {
//   final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
//   final TextEditingController _usernameController = TextEditingController();
//   final TextEditingController _passwordController = TextEditingController();
//   String _errorMessage = '';
//
//   Future<void> _login() async {
//     if (_formKey.currentState!.validate()) {
//       final response = await http.post(
//         Uri.parse("http://gloster.tekhsol.com/app/loginapp"), // Replace with your API endpoint
//         headers: {
//           'Content-Type': 'application/json',
//         },
//         body: json.encode({'username': 'admin', 'password': 12345}),
//       );
//
//       if (response.statusCode == 200) {
//         // Successful login
//         // ignore: use_build_context_synchronously
//         Navigator.push(
//           context,
//           MaterialPageRoute(builder: (context) => const SuccessPage()),
//         );
//       } else {
//         // Login failed
//         final responseData = json.decode(response.body);
//         setState(() {
//           _errorMessage = responseData['message'];
//         });
//       }
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Tekhsol'),
//       ),
//       body: Center(
//         child: Form(
//           key: _formKey,
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: <Widget>[
//               const Text(
//                 "Login Screen",
//                 textAlign: TextAlign.center,
//                 textScaleFactor: 2.0,
//                 style: TextStyle(
//                   color: Colors.blueAccent,
//                   fontWeight: FontWeight.w500,
//                 ),
//               ),
//               TextFormField(
//                 controller: _usernameController,
//                 validator: (value) {
//                   if (value == null || value.isEmpty || value != "admin") {
//                     return 'Please enter your username';
//                   }
//                   return null;
//                 },
//                 decoration: const InputDecoration(
//                   labelText: 'Username',
//                 ),
//               ),
//               TextFormField(
//                 controller: _passwordController,
//                 obscureText: true,
//                 validator: (value) {
//                   // ignore: unrelated_type_equality_checks
//                   if (value == null || value.isEmpty || value != "12345") {
//                     return 'Please enter your password';
//                   }
//                   return null;
//                 },
//                 decoration: const InputDecoration(
//                   labelText: 'Password',
//                 ),
//               ),
//               Text(
//                 _errorMessage,
//                 style: const TextStyle(color: Colors.red),
//               ),
//               const SizedBox(height: 16),
//               ElevatedButton(
//                 onPressed: _login,
//                 child: const Text('Login'),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
//
// postData() async {
//   var response = await http.post(
//       Uri.parse( "http://gloster.tekhsol.com/app/loginapp"),
//       body: {"id": 1.toString(), "username": "admin", "password": 12345 });
//   if (kDebugMode) {
//     print(response.body);
//   }
// }
//
// class SuccessPage extends StatelessWidget {
//   const SuccessPage({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Cumulative Data Screen'),
//       ),
//       body: const Center(
//         child: Text('Login Successful!'),
//       ),
//     );
//   }
// }
//
//
//
//
//

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

void main() {
  runApp(MaterialApp(
    home: DashboardView1(),
  ));
}

class DashboardView1 extends StatefulWidget {
  @override
  _DashboardView1State createState() => _DashboardView1State();
}

class _DashboardView1State extends State<DashboardView1> {
  Map<String, dynamic> jsonData = {};

  // Function to fetch JSON data from the API
  Future<void> fetchData() async {
    final apiUrl = 'http://gloster.tekhsol.com/app/cumulativedata'; // API endpoint
    final response = await http.post(
      Uri.parse(apiUrl),
      headers: {
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        // Add any required POST data here if needed
      }),
    );

    if (response.statusCode == 200) {
      setState(() {
        jsonData = json.decode(response.body);
      });
    } else {
      print('Failed to load data. Status code: ${response.statusCode}');
    }
  }

  @override
  void initState() {
    super.initState();
    fetchData(); // Call the function to fetch data when the widget initializes
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Cumulative Data Dashboard'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text('Run Machine Count: ${jsonData['runmachinecount']}'),
            Text('Stop Machine Count: ${jsonData['stopmachinecount']}'),
            Text('Manual Stop Count: ${jsonData['manualstopcount']}'),
            Text('Warp Stop Count: ${jsonData['warpstopcount']}'),
            Text('Weft Stop Count: ${jsonData['weftstopcount']}'),
            Text('Long Stop Count: ${jsonData['longstopcount']}'),
          ],
        ),
      ),
    );
  }
}



