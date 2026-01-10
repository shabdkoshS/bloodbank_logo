// // screens/login_screen.dart
// import 'package:blood_bank_logo/projet2/accpt_home.dart';
// import 'package:blood_bank_logo/projet2/admin_home.dart';
// import 'package:blood_bank_logo/projet2/donor_home.dart';
// import 'package:blood_bank_logo/projet2/service.dart';
// import 'package:flutter/material.dart';

// class LoginScreen extends StatefulWidget {
//   @override
//   State<LoginScreen> createState() => _LoginScreenState();
// }

// class _LoginScreenState extends State<LoginScreen> {
//   final _auth = AuthService();
//   String email = "", password = "";

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("Login")),
//       body: Padding(
//         padding: EdgeInsets.all(16),
//         child: Column(children: [
//           TextField(
//               decoration: InputDecoration(labelText: "Email"),
//               onChanged: (v) => email = v),
//           TextField(
//               decoration: InputDecoration(labelText: "Password"),
//               obscureText: true,
//               onChanged: (v) => password = v),
//           SizedBox(height: 16),
//           ElevatedButton(
//             onPressed: () async {
//               await _auth.login(email, password);
//               final user = await _auth.getCurrentUserProfile();

//               if (user == null) return;

//               switch (user.role) {
//                 case "admin":
//                   Navigator.pushReplacement(
//                       context, MaterialPageRoute(builder: (_) => HomeAdmin()));
//                   break;
//                 case "donor":
//                   Navigator.pushReplacement(
//                       context, MaterialPageRoute(builder: (_) => HomeDonor()));
//                   break;
//                 case "acceptor":
//                   Navigator.pushReplacement(context,
//                       MaterialPageRoute(builder: (_) => HomeAcceptor()));
//                   break;
//               }
//             },
//             child: Text("Login"),
//           )
//         ]),
//       ),
//     );
//   }
// }
