// ignore_for_file: library_private_types_in_public_api, duplicate_ignore

import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:api_login_screen/machineScreen.dart';
import 'package:api_login_screen/cumulative.dart';
import 'package:api_login_screen/machineScreen1.dart';


void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Login Screen',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const LoginScreen(),
    );
  }
}

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  String _errorMessage = '';

  Future<void> _login() async {
    if (_formKey.currentState!.validate()) {
      final response = await http.post(
        Uri.parse("http://gloster.tekhsol.com/app/loginapp"),
        headers: {
          'Content-Type': 'application/json',
        },
        body: json.encode({'username': 'admin', 'password': 12345}),
      );
      if (response.statusCode == 200) {
        // Successful login
        // ignore: use_build_context_synchronously
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const DashboardSelectionPage()),
        );
      } else {
        // Login failed
        final responseData = json.decode(response.body);
        setState(() {
          _errorMessage = responseData['message'];
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tekhsol'),
      ),
      body: Center(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              const Text(
                "Login Screen",
                textAlign: TextAlign.center,
                textScaleFactor: 2.0,
                style: TextStyle(
                  color: Colors.blueAccent,
                  fontWeight: FontWeight.w500,
                ),
              ),
              TextFormField(
                controller: _usernameController,
                validator: (value) {
                  if (value == null || value.isEmpty || value != "admin") {
                    return 'Please enter your username';
                  }
                  return null;
                },
                decoration: const InputDecoration(
                  labelText: 'Username',
                ),
              ),
              TextFormField(
                controller: _passwordController,
                obscureText: true,
                validator: (value) {
                  // ignore: unrelated_type_equality_checks
                  if (value == null || value.isEmpty || value != "12345") {
                    return 'Please enter your password';
                  }
                  return null;
                },
                decoration: const InputDecoration(
                  labelText: 'Password',
                ),
              ),
              Text(
                _errorMessage,
                style: const TextStyle(color: Colors.red),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: _login,
                child: const Text('Login'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// postData() async {
//   var response = await http.post(
//       Uri.parse( "http://gloster.tekhsol.com/app/loginapp"),
//       body: {"id": 1.toString(), "username": "admin", "password": 12345 });
//   if (kDebugMode) {
//     print(response.body);
//   }
// }
// ignore: must_be_immutable
class DashboardSelectionPage extends StatelessWidget {
  const DashboardSelectionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cumulative Data Screen')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => DashboardView()),
                );
              },
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 45, vertical: 50), // Adjust these values
              ),
              child: const Text('RUNNING'),
            ),
            const SizedBox(height: 20), // Add spacing between buttons
            ElevatedButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => DashboardView2()),
                );
              },
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 60, vertical: 50), // Adjust these values
              ),
              child: const Text('STOP'),
            ),
            const SizedBox(height: 20), // Add spacing between buttons
            ElevatedButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => DashboardView1()),
                );
              },
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 60, vertical: 50), // Adjust these values
              ),
              child: const Text('Status'),
            ),
          ],
        ),
      ),
    );
  }
}

void setState(Null Function() param0) {
}
// class DashboardView extends StatefulWidget {
//   const DashboardView({super.key});
//
//   @override
//   _DashboardViewState createState() => _DashboardViewState();
// }
//
// class _DashboardViewState extends State<DashboardView> {
//   List<Map<String, dynamic>> jsonData = [];
//
//   // Function to fetch JSON data from the API
//   Future<void> fetchData() async {
//     const apiUrl = 'http://gloster.tekhsol.com/app/productionlive'; // API endpoint
//     final response = await http.post(
//       Uri.parse(apiUrl),
//       headers: {
//         'Content-Type': 'application/json',
//       },
//       body: jsonEncode({
//         // Add any required POST data here if needed
//       }),
//     );
//
//     if (response.statusCode == 200) {
//       setState(() {
//         jsonData = List<Map<String, dynamic>>.from(json.decode(response.body));
//       });
//     } else {
//       print('Failed to load data. Status code: ${response.statusCode}');
//     }
//   }
//
//   @override
//   void initState() {
//     super.initState();
//     fetchData(); // Call the function to fetch data when the widget initializes
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Dashboard View'),
//       ),
//       body: ListView.builder(
//         itemCount: jsonData.length,
//         itemBuilder: (context, index) {
//           final item = jsonData[index];
//           return Card(
//             margin: const EdgeInsets.all(16.0),
//             elevation: 4.0,
//             child: Padding(
//               padding: const EdgeInsets.all(16.0),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text('Machine: ${item['machine']}'),
//                   Text('Machine Status: ${item['machine_status']}'),
//                   Text('Actual Efficiency: ${item['actual_efficiency']}'),
//                   Text('Production Efficiency: ${item['production_efficiency']}'),
//                   Text('RPM: ${item['rpm']}'),
//                   Text('Picks: ${item['picks']}'),
//                   Text('KPicks: ${item['kpicks']}'),
//                   Text('Meter: ${item['meter']}'),
//                 ],
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
// }








// void main() {
//   runApp(MaterialApp(
//     home: DashboardOne(),
//   ));
// }


// class DashboardOne extends StatelessWidget {
//   static get stringResponse => null;
//
//
//   // Future apicall() async{
//   //   http.Response response;
//   //   response = await http.post(Uri.parse("http://gloster.tekhsol.com/app/productionlive"));
//   //   if (response.statusCode == 200){
//   //     setState(() {
//   //       var stringResponse = response.body;
//   //
//   //     });
//   //   }
//   // }
//   final List<String> subDashboardNames = [
//     'Loom_271',
//     'Loom_272',
//     'Loom_273',
//     // 'Loom_274',
//     // Add more sub-dashboard names
//     // 'Loom_279',
//   ];
//
//   DashboardOne({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Individual Running machine screen')),
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: List.generate(subDashboardNames.length, (index) {
//             return Column(
//               children: [
//                 Container(
//
//                   decoration: BoxDecoration(
//                     color: Colors.blue,
//                     borderRadius: BorderRadius.circular(15)
//                   ),
//
//                   width: 350,
//                   height: 150,
//
//                   child: Column(
//                     children: [
//                       Text("hi"),
//                       Divider(color: Colors.black,),
//                       ElevatedButton(
//                         onPressed: () {
//                           Navigator.push(
//                             context,
//                             MaterialPageRoute(
//                               builder: (context) => SubDashboardPage(
//                                 subDashboardName: subDashboardNames[index],
//                               ),
//                             ),
//                           );
//                         },
//                         style: ElevatedButton.styleFrom(
//                           elevation: 0,
//                           //padding: const EdgeInsets.symmetric(horizontal: 110, vertical: 80),
//                           //minimumSize: const Size(200, 60),
//                           backgroundColor: Colors.blue
//                         ),
//                         child: Text(subDashboardNames[index]),
//                       ),
//                     ],
//                   ),
//                 ),
//                 const SizedBox(height: 10), // Add spacing between buttons
//               ],
//             );
//           }),
//         ),
//       ),
//     );
//   }
// }



// class SubDashboardPage extends StatelessWidget {
//   final String subDashboardName;
//
//   const SubDashboardPage({super.key, required this.subDashboardName});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text(subDashboardName)),
//       body: Center(
//         child: Text(
//           'Welcome to $subDashboardName!',
//           style: const TextStyle(fontSize: 18),
//         ),
//       ),
//     );
//   }
// }
//
// class DashboardTwo extends StatelessWidget {
//   final List<String> subDashboardNames = [
//     'Loom_271',
//     'Loom_272',
//     'Loom_273',
//     // 'Loom_274',
//     // Add more sub-dashboard names
//     // 'Loom_279',
//   ];
//
//   DashboardTwo({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Individual Stop machine screen')),
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: List.generate(subDashboardNames.length, (index) {
//             return Column(
//               children: [
//                 ElevatedButton(
//                   onPressed: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(
//                         builder: (context) => SubDashboardPage(
//                           subDashboardName: subDashboardNames[index],
//                         ),
//                       ),
//                     );
//                   },
//                   style: ElevatedButton.styleFrom(
//                     padding: const EdgeInsets.symmetric(horizontal: 110, vertical: 80),
//                     minimumSize: const Size(200, 60),
//                   ),
//                   child: Text(subDashboardNames[index]),
//                 ),
//                 const SizedBox(height: 10), // Add spacing between buttons
//               ],
//             );
//           }),
//         ),
//       ),
//     );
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
//       body: Center(
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//           children: [
//             Container(
//               width: 150,
//               height: 100,
//               color: Colors.blue,
//               child: const Center(child: Text("RUNNING")),
//             ),
//             Container(
//               width: 150,
//               height: 100,
//               color: Colors.blue,
//               child: const Center(child: Text("STOP")),
//
//
//             )
//           ],
//         ),
//       ),
//     );
//   }
// }
//
// class RectangleWidget extends StatelessWidget {
//   final double width;
//   final double height;
//   final Color color;
//
//   const RectangleWidget({super.key,
//     required this.width,
//     required this.height,
//     required this.color,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: width,
//       height: height,
//       color: color,
//     );
//   }
// }
// // @override
// // Widget build(BuildContext context) {
// //   return Scaffold(
// //     appBar: AppBar(
// //       title: const Text('Cumulative Data Screen'),
// //     ),
// //     body: const Center(
// //       child: Text('Login Successful!'),
// //     ),
// //   );
// // }