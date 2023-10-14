import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

void main() {
  runApp(MaterialApp(
    home: DashboardView2(),
  ));
}

class DashboardView2 extends StatefulWidget {
  @override
  _DashboardView2State createState() => _DashboardView2State();
}

class _DashboardView2State extends State<DashboardView2> {
  List<Map<String, dynamic>> jsonData = [];

  // Function to fetch JSON data from the API
  Future<void> fetchData() async {
    final apiUrl = 'http://gloster.tekhsol.com/app/productionlive'; // API endpoint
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
        jsonData = List<Map<String, dynamic>>.from(json.decode(response.body));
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
        title: Text('Stop Machine Status'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            for (var item in jsonData)
              if (item['machine_status'] == '0')
                Column(
                  children: [
                    ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => MachineDetailsPage(
                              machineData: item,
                            ),
                          ),
                        );
                      },
                      child: Text('Machine ${item['machine']}'),
                    ),
                    SizedBox(height: 16), // Add vertical spacing between buttons
                  ],
                ),
          ],
        ),
      ),
    );
  }
}

class MachineDetailsPage extends StatelessWidget {
  final Map<String, dynamic> machineData;

  MachineDetailsPage({required this.machineData});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Machine Details - ${machineData['machine']}'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text('Machine Status: ${machineData['machine_status']}'),
            Text('Actual Efficiency: ${machineData['actual_efficiency']}'),
            Text('Production Efficiency: ${machineData['production_efficiency']}'),
            Text('RPM: ${machineData['rpm']}'),
            Text('Picks: ${machineData['picks']}'),
            Text('KPicks: ${machineData['kpicks']}'),
            Text('Meter: ${machineData['meter']}'),
          ],
        ),
      ),
    );
  }
}
