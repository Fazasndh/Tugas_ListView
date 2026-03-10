import 'package:flutter/material.dart';
import 'detail_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  // Data Peminjaman Kamera (Kasus Sistem Informasi Rental)
  final List<Map<String, String>> cameraList = const [
    {"tipe": "Sony A7III", "harga": "Rp 350.000/hari", "status": "Tersedia", "desc": "Full frame mirrorless, cocok untuk video profesional."},
    {"tipe": "Canon EOS R6", "harga": "Rp 400.000/hari", "status": "Disewa", "desc": "Stabilizer mantap, cocok untuk wedding photography."},
    {"tipe": "Fujifilm X-T4", "harga": "Rp 250.000/hari", "status": "Tersedia", "desc": "Warna khas fuji, favorit untuk street photography."},
    {"tipe": "Lumix GH5", "harga": "Rp 300.000/hari", "status": "Tersedia", "desc": "Andalan para videografer YouTube."},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Rental Kamera Jogja")),
      body: ListView.builder(
        itemCount: cameraList.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            child: ListTile(
              leading: const Icon(Icons.camera_alt, color: Colors.teal),
              title: Text(cameraList[index]['tipe']!),
              subtitle: Text(cameraList[index]['harga']!),
              trailing: Text(cameraList[index]['status']!, 
                style: TextStyle(color: cameraList[index]['status'] == "Tersedia" ? Colors.green : Colors.red)),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => DetailPage(camera: cameraList[index])),
                );
              },
            ),
          );
        },
      ),
    );
  }
}