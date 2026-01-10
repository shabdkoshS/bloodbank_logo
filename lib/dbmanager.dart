// ignore_for_file: unused_import, duplicate_import
import 'package:flutter/cupertino.dart';
import 'dart:async';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DbManager {
  late Database _datebase;

  Future openDB() async {
    _datebase = await openDatabase(
        join(await getDatabasesPath(), "mydonner.db"),
        version: 1, onCreate: (Database db, int version) async {
      await db.execute(
          "CREATE TABLE donners(id INTEGER PRIMARY KEY AUTOINCREMENT,name TEXT,age TEXT,bgroup TEXT,phone TEXT)");
    });
  }

  Future<int> insertStudent(Donner donner) async {
    await openDB();

    return await _datebase.insert('donners', donner.toMap());
  }

  Future<List<Map<String, dynamic>>> getStudentList() async {
    print("called::::::::::::");
    await openDB();
    final List<Map<String, dynamic>> maps = await _datebase.query('donners');
    // print("called::::::::::::${maps.length} nnos");

    // List<Donner> s = maps
    //     .map((k) => Donner(
    //           id: k['id'],
    //           name: k['name'],
    //           age: k['age'],
    //           bgroup: k['bgrop'],
    //           phone: k['phone'],
    //         ))
    //     .toList();

    // print("called::::::::::::${s.length} nnos111");
    return maps;
  }

  Future<int> updateStudent(Donner donner) async {
    await openDB();
    return await _datebase.update('donners', donner.toMap(),
        where: 'id=?', whereArgs: [donner.id]);
  }

  Future<void> deleteStudent(int? id) async {
    await openDB();
    await _datebase.delete("donners", where: "id = ? ", whereArgs: [id]);
  }
}

class Donner {
  int? id;
  final String name;
  final String age;
  final String phone;
  final String bdgoup;
  final String location;
  final String role; // donor | acceptor | admin;
  Donner(
      {this.id,
      required this.name,
      required this.age,
      required this.bdgoup,
      required this.location,
      required this.phone,
      required this.role});
  Map<String, dynamic> toMap() {
    return {
      "name": name,
      "age": age,
      "phone": phone,
      "bgroup": bdgoup,
      "location": location
    };
  }
}
