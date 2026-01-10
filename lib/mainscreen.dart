import 'package:blood_bank_logo/dbmanager.dart';
import 'package:blood_bank_logo/logpage.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  DbManager dbManager = DbManager();
  int index = 0;
  // String? encodeQueryparameters(Map<String, String> params) {
  //   return params.entries
  //       .map((MapEntry<String, String> e) =>
  //           '${Uri.encodeComponent(e.key)}=${Uri.encodeComponent(e.value)}')
  //       .join('&');
  // }

  // ignore: non_constant_identifier_names
  void Call(String no) {
    // ignore: unnecessary_brace_in_string_interps, unused_local_variable
    final Uri callLaunchUri = Uri.parse("tel:${no}");
    launchUrl(callLaunchUri);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          'Donors',
          style: TextStyle(
            fontSize: 24.0,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: Colors.red.shade200,
      ),
      body: FutureBuilder(
        future: dbManager.getStudentList(),
        builder: (BuildContext context,
            AsyncSnapshot<List<Map<String, dynamic>>> snapshot) {
          if (snapshot.hasData) {
            return ListView.builder(
              itemCount: snapshot.data!.length,
              itemBuilder: (context, index) {
                return ListTile(
                  // ignore: unnecessary_string_interpolations
                  title: Text(
                    "${snapshot.data![index]['name' 'bgroup']}",
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                  ),
                  trailing: Text("${snapshot.data![index]['bgroup']}"),
                  onTap: () {
                    showDialog(
                        context: context,
                        builder: (BuildContext context) {
                          return AlertDialog(
                            title: Text("Details"),
                            content: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("Name : ${snapshot.data![index]['name']}"),
                                Text("Age : ${snapshot.data![index]['age']}"),
                                Text(
                                    "Blood Group : ${snapshot.data![index]['bgroup']}"),
                                Text(
                                    "Mobile Phone : ${snapshot.data![index]['phone']}"),
                                Text(
                                    "location : ${snapshot.data![index]['location']}"),
                              ],
                            ),
                            actions: [
                              TextButton(
                                  onPressed: () {
                                    Call("${snapshot.data![index]['phone']}");
                                  },
                                  child: Icon(Icons.phone)),
                              TextButton(
                                  onPressed: () {
                                    Navigator.of(context).pop();
                                  },
                                  child: Text('OK')),
                            ],
                          );
                        });
                  },
                );
              },
            );
          } else {
            return const CircularProgressIndicator();
          }
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const Login(),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
