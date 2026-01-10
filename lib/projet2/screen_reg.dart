// // screens/register_screen.dart
// import 'package:blood_bank_logo/projet2/model_user.dart';
// import 'package:blood_bank_logo/projet2/service.dart';
// import 'package:flutter/material.dart';

// class RegisterScreen extends StatefulWidget {
//   @override
//   State<RegisterScreen> createState() => _RegisterScreenState();
// }

// class _RegisterScreenState extends State<RegisterScreen> {
//   final _authService = AuthService();
//   final _formKey = GlobalKey<FormState>();

//   String name = "", phone = "", bloodGroup = "", location = "";
//   String role = "donor";
//   String email = "", password = "";

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("Register")),
//       body: Form(
//         key: _formKey,
//         child: ListView(
//           padding: EdgeInsets.all(16),
//           children: [
//             TextFormField(
//                 decoration: InputDecoration(labelText: "Name"),
//                 onChanged: (v) => name = v),
//             TextFormField(
//                 decoration: InputDecoration(labelText: "Contact"),
//                 onChanged: (v) => phone = v),
//             TextFormField(
//                 decoration: InputDecoration(labelText: "Blood Group"),
//                 onChanged: (v) => bloodGroup = v),
//             TextFormField(
//                 decoration: InputDecoration(labelText: "Location"),
//                 onChanged: (v) => location = v),
//             DropdownButtonFormField(
//               value: role,
//               items: ["donor", "acceptor", "admin"]
//                   .map((r) =>
//                       DropdownMenuItem(value: r, child: Text(r.toUpperCase())))
//                   .toList(),
//               onChanged: (v) => role = v!,
//             ),
//             TextFormField(
//                 decoration: InputDecoration(labelText: "Email"),
//                 onChanged: (v) => email = v),
//             TextFormField(
//                 decoration: InputDecoration(labelText: "Password"),
//                 obscureText: true,
//                 onChanged: (v) => password = v),
//             SizedBox(height: 16),
//             ElevatedButton(
//               onPressed: () async {
//                 final user = AppUser(
//                   id: "",
//                   name: name,
//                   phone: phone,
//                   bloodGroup: bloodGroup,
//                   location: location,
//                   role: role,
//                 );

//                 await _authService.registerUser(
//                   email: email,
//                   password: password,
//                   user: user.copyWith(id: "temp"),
//                 );
//               },
//               child: Text("Register"),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
