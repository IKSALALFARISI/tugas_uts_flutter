import 'package:flutter/material.dart';

void main() {
  runApp(SigliGoApp());
}

class SigliGoApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SigliGo',
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  // Data menggunakan List standar yang kompatibel dengan semua versi Flutter
  final List<String> namaTempat = [
    'Mi Caluk Grong-Grong',
    'Pantai Pelangi Sigli',
    'Kopi Solong Sigli',
  ];

  final List<String> kategoriTempat = ['Kuliner', 'Wisata', 'Kuliner'];

  final List<String> detailTempat = [
    'Mi khas Pidie dengan bumbu kacang kental yang pedas manis dan taburan kerupuk merah.',
    'Tempat bersantai sore hari di pusat kota Sigli sambil menikmati angin laut.',
    'Tempat nongkrong untuk menikmati kopi saring khas Aceh.',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('SigliGo - Kuliner & Wisata'),
        backgroundColor: Colors.deepOrange,
      ),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Selamat Datang di Sigli',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Expanded(
              child: ListView.builder(
                itemCount: namaTempat.length,
                itemBuilder: (context, index) {
                  return Card(
                    child: ListTile(
                      leading: Icon(
                        Icons.location_on,
                        color: Colors.deepOrange,
                      ),
                      title: Text(
                        namaTempat[index],
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Text(kategoriTempat[index]),
                      trailing: Icon(Icons.arrow_forward),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => DetailScreen(
                              namaTempat[index],
                              kategoriTempat[index],
                              detailTempat[index],
                            ),
                          ),
                        );
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class DetailScreen extends StatelessWidget {
  final String nama;
  final String kategori;
  final String deskripsi;

  // Constructor jadul yang tidak akan memicu error Null Safety / Required
  DetailScreen(this.nama, this.kategori, this.deskripsi);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(nama), backgroundColor: Colors.deepOrange),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              nama,
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 5),
            Text(
              'Kategori: ' + kategori,
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey,
                fontWeight: FontWeight.bold,
              ),
            ),
            Divider(height: 30),
            Text(
              'Tentang Tempat Ini:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text(deskripsi, style: TextStyle(fontSize: 16, height: 1.5)),
            Spacer(),
            // Menggunakan FlatButton/RaisedButton lama agar tidak error di SDK lawas
            Container(
              width: double.infinity,
              height: 50,
              color: Colors.deepOrange,
              child: MaterialButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Membuka Google Maps...')),
                  );
                },
                child: Text(
                  'Buka Rute Lokasi',
                  style: TextStyle(fontSize: 16, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
