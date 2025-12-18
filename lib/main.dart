import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

void main() => runApp(MaterialApp(
      home: HalamanTugas(),
      debugShowCheckedModeBanner: false,
    ));

class HalamanTugas extends StatefulWidget {
  @override
  _HalamanTugasState createState() => _HalamanTugasState();
}

class _HalamanTugasState extends State<HalamanTugas> {
  // Menggunakan IP Laptop kamu agar bisa diakses HP/Emulator
  final String url = "http://180.19.15.58:8080/tasks";

  Future<List> ambilData() async {
    final response = await http.get(Uri.parse(url));
    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception('Gagal mengambil data dari server');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Daftar Tugas - API CI4"),
        backgroundColor: Colors.blueAccent,
      ),
      body: FutureBuilder<List>(
        future: ambilData(),
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            return ListView.builder(
              itemCount: snapshot.data?.length,
              itemBuilder: (context, index) {
                return Card(
                  margin: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  child: ListTile(
                    leading: CircleAvatar(child: Text("${index + 1}")),
                    title: Text(snapshot.data![index]['judul']),
                    subtitle: Text(snapshot.data![index]['deskripsi'] ?? "Tanpa Deskripsi"),
                    trailing: Container(
                      padding: EdgeInsets.all(5),
                      decoration: BoxDecoration(
                        color: Colors.green[100],
                        borderRadius: BorderRadius.circular(5)
                      ),
                      child: Text(snapshot.data![index]['status']),
                    ),
                  ),
                );
              },
            );
          } else if (snapshot.hasError) {
            return Center(child: Text("Gagal Terhubung ke Server Laptop"));
          }
          return Center(child: CircularProgressIndicator());
        },
      ),
    );
  }
}