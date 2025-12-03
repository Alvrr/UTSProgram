import 'package:flutter/material.dart';
// import tambahan
import 'package:pertemuan1/api_service.dart';
import 'package:pertemuan1/delivery_task_model.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  // instance ApiService
  final ApiService _apiService = ApiService();
  // future untuk hasil fetch
  late Future<List<DeliveryTask>> _tasksFuture;

  @override
  void initState() {
    super.initState();
    // panggil API
    _tasksFuture = _apiService.fetchDeliveryTasks();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('LogiTrack - Dashboard'),
        backgroundColor: Colors.blueAccent,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              // Aksi logout akan ditambahkan pada modul selanjutnya
              Navigator.pop(context);
            },
          ),
        ],
      ),
      // REPLACED: ListView statis -> FutureBuilder
      body: FutureBuilder<List<DeliveryTask>>(
        future: _tasksFuture,
        builder: (context, snapshot) {
          // loading
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          // error
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          final data = snapshot.data;
          // data ada & tidak kosong
          if (data != null && data.isNotEmpty) {
            return ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: data.length,
              itemBuilder: (context, index) {
                final task = data[index];
                return Card(
                  margin: const EdgeInsets.symmetric(
                    vertical: 8,
                    horizontal: 0,
                  ),
                  child: ListTile(
                    leading: const Icon(
                      Icons.local_shipping,
                      color: Colors.blueAccent,
                      size: 40,
                    ),
                    title: Text(
                      'Nomor Resi: ${task.resi}',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: Text('Tujuan Pengiriman: ${task.penerima}'),
                    trailing: Text(
                      task.is_delivered ? 'Terkirim' : 'Proses',
                      style: TextStyle(
                        color: task.is_delivered ? Colors.green : Colors.blue,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    onTap: () {
                      // aksi ketika task diketuk
                    },
                  ),
                );
              },
            );
          }
          // data kosong
          return const Center(child: Text('Tidak ada data pengiriman.'));
        },
      ),
    );
  }
}
