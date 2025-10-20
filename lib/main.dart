import 'package:flutter/material.dart';
import 'profil_mahasiswa_widget.dart'; // pastikan ini sesuai dengan nama file kamu

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ProfilMahasiswaWidget(), // widget dari file profil_mahasiswa_widget.dart
    );
  }
}
