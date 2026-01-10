// ignore_for_file: prefer_is_empty
import 'package:blood_bank_logo/dbmanager.dart';
import 'package:blood_bank_logo/location_serv.dart';
import 'package:blood_bank_logo/mainscreen.dart';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:geolocator/geolocator.dart';

// ignore: camel_case_types
class donate extends StatefulWidget {
  donate({super.key});
  get Location =>
      Location(latitude: Position, longitude: Position, timestamp: Position);

  @override
  State<donate> createState() => _donateState();
}

// ignore: camel_case_types
class _donateState extends State<donate> {
  DbManager dbManager = DbManager();

  final _nameController = TextEditingController();
  final _agectrlr = TextEditingController();
  final _grpctrlr = TextEditingController();
  final _phctrlr = TextEditingController();
  final _formkey = GlobalKey<FormState>();
  final _location = TextEditingController();
  String _selectedbloodgroup = 'A+';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Add Donor',
          style: TextStyle(
            fontSize: 15.0,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: Colors.red.shade200,
      ),
      body: Form(
        key: _formkey,
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                "assets/bloodbank.jpeg",
                height: 80,
                width: 100,
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextField(
                  controller: _nameController,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: 'Name',
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextField(
                  controller: _agectrlr,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: 'Age',
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: DropdownButtonFormField<String>(
                  value: _selectedbloodgroup,
                  onChanged: (String? newValue) {
                    setState(() {
                      _selectedbloodgroup = newValue!;
                    });
                  },
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: 'Blood Group',
                  ),
                  validator: (String? value) {
                    return (value!.length == 0) ? '' : null;
                  },
                  items: <String>[
                    'A+',
                    'A-',
                    'B+',
                    'B-',
                    'O+',
                    'O-',
                    'AB+',
                    'AB-'
                  ].map<DropdownMenuItem<String>>((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Text(value),
                    );
                  }).toList(),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextFormField(
                  controller: _phctrlr,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: 'Mobile Number',
                  ),
                  validator: (String? value) {
                    return (value!.length == 0) ? '' : null;
                  },
                ),
              ),
              Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ElevatedButton(
                    onPressed: () async {
                      try {
                        Position position = await getCurrentLocation();
                        print("Latitude: ${position.latitude}");
                        print("Longitude: ${position.longitude}");
                      } catch (e) {
                        print(e);
                      }
                    },
                    child: const Text("Location"),
                  )),
              const SizedBox(height: 20.0),
              ElevatedButton(
                onPressed: () {
                  Navigator.of(context).push(
                      MaterialPageRoute(builder: (context) => MainScreen()));
                  print("validating");
                  if (_formkey.currentState!.validate()) {
                    final name = _nameController.text;
                    final age = _agectrlr.text;
                    final bdgoup = _grpctrlr.text;
                    final phone = _phctrlr.text;
                    final location = _location.text;

                    final donor = Donner(
                        name: name,
                        age: age,
                        bdgoup: bdgoup,
                        phone: phone,
                        location: location,
                        role: '');
                    dbManager.insertStudent(donor).then((value) {
                      print("inserted");
                      Fluttertoast.showToast(
                        msg: "Registration Sucessfull",
                        gravity: ToastGravity.CENTER,
                        toastLength: Toast.LENGTH_SHORT,
                        textColor: Colors.yellow,
                      );
                      // Navigator.of(context).push(MaterialPageRoute(
                      //   builder: (context) => MainScreen(),
                      // ));
                    });

                    _agectrlr.clear();
                    _grpctrlr.clear();
                    _phctrlr.clear();
                    _nameController.clear();
                    _location.clear();
                  }
                },
                child: const Text('Submit'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
