import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

void main() {
  runApp(MaterialApp(
    home: DashboardView(),
  ));
}

class DashboardView extends StatefulWidget {
  @override
  _DashboardViewState createState() => _DashboardViewState();
}

class _DashboardViewState extends State<DashboardView> {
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
        title: Text('Running Machine Status'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            for (var item in jsonData)
              if (item['machine_status'] == '1')
                Column(
                  children: [
                    ElevatedButton(
                      onPressed: () {
                        var machineData;
                        if (machineData['machine_status'] == '1') {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => MachineDetailsPage(
                                machineData: machineData,
                              ),
                            ),
                          );
                        } else {
                          // Handle the case where machine_status is not 1 (optional).
                        }
                      },
                      child: Text('Running'),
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

  // ignore: prefer_const_constructors_in_immutables
  MachineDetailsPage({super.key, required this.machineData});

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

class MachineData {
  final String machine;
  final String machineStatus;
  final String actualEfficiency;
  final String productionEfficiency;
  final String rpm;
  final String picks;
  final String kpicks;
  final String meter;

  MachineData({
    required this.machine,
    required this.machineStatus,
    required this.actualEfficiency,
    required this.productionEfficiency,
    required this.rpm,
    required this.picks,
    required this.kpicks,
    required this.meter,
  });

  factory MachineData.fromJson(Map<String, dynamic> json) {
    return MachineData(
      machine: json['machine'],
      machineStatus: json['machine_status'],
      actualEfficiency: json['actual_efficiency'],
      productionEfficiency: json['production_efficiency'],
      rpm: json['rpm'],
      picks: json['picks'],
      kpicks: json['kpicks'],
      meter: json['meter'],
    );
  }
}
