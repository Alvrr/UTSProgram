import 'package:flutter/material.dart';
import 'Dashboard_page.dart';
import 'package:pertemuan1/api_service.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  // 1. Tambahkan GlobalKey untuk Form
  final _formKey = GlobalKey<FormState>();

  // ✅ 1. Variabel state untuk melacak visibilitas password
  bool _isObscure = true;

  // ✅ 2. Controller untuk email & password
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  // ✅ 3. Membuat instance dari ApiService
  final apiService = ApiService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('LogiTrack - Login'),
        backgroundColor: Colors.blueAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        // 2. Bungkus Column dengan Form dan berikan key
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              // Ikon atau Logo
              const Icon(
                Icons.local_shipping,
                size: 80,
                color: Colors.blueAccent,
              ),
              const SizedBox(height: 48),

              // 3. Mengganti TextField menjadi TextFormField
              // Untuk TextFormField Email:
              TextFormField(
                controller: _emailController,
                decoration: const InputDecoration(
                  labelText: 'Email',
                  border: OutlineInputBorder(),
                ),
                // Tambahkan validator untuk email
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Email tidak boleh kosong';
                  }
                  // Validasi format email sederhana
                  if (!value.contains('@')) {
                    return 'Masukkan format email yang valid';
                  }
                  return null; // Return null jika valid
                },
              ),
              const SizedBox(height: 16),

              // Untuk TextFormField Password:
              TextFormField(
                controller: _passwordController,
                obscureText: _isObscure, // teks password tersembunyi secara default
                decoration: InputDecoration(
                  labelText: 'Password',
                  border: const OutlineInputBorder(),
                  // Tambahkan ikon di ujung kanan
                  suffixIcon: IconButton(
                    icon: Icon(
                      _isObscure
                          ? Icons.visibility_off
                          : Icons.visibility,
                    ),
                    onPressed: () {
                      // Ubah state visibilitas password
                      setState(() {
                        _isObscure = !_isObscure;
                      });
                    },
                  ),
                ),
                // Tambahkan validator untuk password
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Password tidak boleh kosong';
                  }
                  if (value.length < 6) {
                    return 'Password minimal harus 6 karakter';
                  }
                  return null; // Return null jika valid
                },
              ),

              const SizedBox(height: 32),

              // 5. Memicu Validasi Saat Tombol Ditekan
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    // 1. Cek apakah form valid
                    if (_formKey.currentState!.validate()) {
                      // Jika form valid, lanjutkan proses
                      print('Form valid!');
                      print('Email: ${_emailController.text}');
                      print('Password: ${_passwordController.text}');

                      // Navigasi ke halaman dashboard
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const DashboardPage(),
                        ),
                      );
                    } else {
                      // Jika form tidak valid, tampilkan pesan di console
                      print('Form tidak valid!');
                    }
                  },
                  child: const Text(
                    'LOGIN',
                    style: TextStyle(fontSize: 18),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}