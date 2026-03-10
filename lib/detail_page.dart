import 'package:flutter/material.dart';

class DetailPage extends StatelessWidget {
  final Map<String, String> camera;
  const DetailPage({super.key, required this.camera});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Detail ${camera['tipe']}")),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(Icons.camera, size: 100, color: Colors.teal),
            const SizedBox(height: 20),
            Text(camera['tipe']!, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
            Text(camera['harga']!, style: const TextStyle(fontSize: 20, color: Colors.teal)),
            const Divider(height: 40),
            const Text("Deskripsi Unit:", style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Text(camera['desc']!, style: const TextStyle(fontSize: 16)),
            const Spacer(),
            const Center(
              child: Text("Faza Sandi Himmawan - 5230311029\nSistem Informasi UTY", 
                textAlign: TextAlign.center, style: TextStyle(color: Colors.grey)),
            ),
          ],
        ),
      ),
    );
  }
}