class DeliveryTask {
  final int id;
  final String resi;
  final String penerima;
  final bool is_delivered;

  const DeliveryTask({
    required this.id,
    required this.resi,
    required this.penerima,
    required this.is_delivered,
  });

  // FIX: Sesuaikan dengan struktur JSONPlaceholder
  factory DeliveryTask.fromJson(Map<String, dynamic> json) {
    return DeliveryTask(
      id: json['id'] ?? 0,
      resi: json['title'] ?? "Tidak ada resi",       // jsonplaceholder pakai 'title'
      penerima: "Penerima UserID ${json['userId']}", // buat penerima dummy
      is_delivered: json['completed'] ?? false,      // 'completed' = boolean
    );
  }
}
