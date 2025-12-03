import 'package:flutter/material.dart';
import 'package:pertemuan1/login_page.dart'; // Import file login.page.dart

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'LogiTrack App', // Tambahkan title untuk aplikasi
      debugShowCheckedModeBanner: false, // Menghilangkan banner debug
      home: LoginPage(), // Menjadikan LoginPage sebagai halaman utama
    );
  }
}
