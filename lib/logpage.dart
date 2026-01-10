// ignore_for_file: prefer_final_fields, unnecessary_string_interpolations, use_build_context_synchronously, unused_local_variable

import 'package:blood_bank_logo/donate.dart';
import 'package:blood_bank_logo/mainscreen.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SharedPreferences prefs = await SharedPreferences.getInstance();
  var email = prefs.getString("email");
  var password = prefs.getString("password");
  print(email);
  print(password);

  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: email == null ? const Login() : const MainScreen(),
    ),
  );
}

class Login extends StatefulWidget {
  const Login({super.key});
  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  TextEditingController _ctrlr = TextEditingController();
  TextEditingController _pctrlr = TextEditingController();
  final _formkey = GlobalKey<FormState>();
  // String? validatePassword(String value) {
  //   RegExp regex =
  //       RegExp(r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[!@#&*~]).{8,}$');
  //   if (value.isEmpty) {
  //     return 'Please enter password';
  //   } else {
  //     if (!regex.hasMatch(value)) {
  //       return 'Enter valid password';
  //     } else {
  //       return null;
  //     }
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Login"),
      ),
      body: Form(
        key: _formkey,
        child: Center(
          child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: TextFormField(
                // validator: (String? value) {
                //   // ignore: prefer_is_empty
                //   return (value!.length == 0) ? 'please fill this field' : null;
                // },
                controller: _ctrlr,
                decoration: const InputDecoration(
                    border: OutlineInputBorder(), hintText: "email"),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: TextFormField(
                // validator: (String? value) {
                //   // ignore: prefer_is_empty
                //  // return validatePassword(value!);
                // },
                obscureText: true,
                decoration: const InputDecoration(
                    border: OutlineInputBorder(), hintText: "pasword"),
                controller: _pctrlr,
              ),
            ),
            ElevatedButton(
              onPressed: () async {
                if (_formkey.currentState!.validate()) {
                  SharedPreferences pref =
                      await SharedPreferences.getInstance();
                  pref.setString("email", "${_ctrlr.text}");
                  pref.setString("password", "${_pctrlr.text}");

                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      // ignore: non_constant_identifier_names
                      builder: (Context) => donate(),
                    ),
                  );
                  Fluttertoast.showToast(
                      msg: "Login Sucessfull",
                      gravity: ToastGravity.BOTTOM,
                      toastLength: Toast.LENGTH_SHORT);
                }
              },
              child: const Text(
                "Login",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.blue,
                ),
              ),
            ),
          ]),
        ),
      ),
    );
  }
}
