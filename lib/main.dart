import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(const SigliGoApp());
}

class SigliGoApp extends StatelessWidget {
  const SigliGoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SigliGo',
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0F0F0F), // Hitam pekat premium
        colorScheme: const ColorScheme.dark(
          primary: Colors.amber, // Kuning kontras tinggi
          surface: Color(0xFF1E1E1E), // Abu-abu gelap untuk kontras kartu
        ),
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String kategoriTerpilih = 'Semua';

  // Data Lokal Kuliner & Wisata Sigli (Resolusi Tinggi & Tajam)
  final List<Map<String, dynamic>> semuaTempat = [
    {
      'nama': 'Mi Caluk Grong-Grong',
      'kategori': 'Kuliner',
      'deskripsi':
          'Mi khas Pidie dengan bumbu kacang kental yang pedas manis dan taburan kerupuk merah. Sangat legendaris di kalangan masyarakat Sigli.',
      'lokasi': 'Grong-Grong, Pinggir Jalan Negara, Sigli',
      'gambar':
          'https://images.unsplash.com/photo-1585032226651-759b368d7246?w=1200&q=90',
    },
    {
      'nama': 'Pantai Pelangi Sigli',
      'kategori': 'Wisata',
      'deskripsi':
          'Tempat bersantai sore hari di pusat kota Sigli sambil menikmati angin laut dan pemandangan matahari terbenam yang indah.',
      'lokasi': 'Kota Sigli, Pidie (Dekat Alun-Alun)',
      'gambar':
          'https://images.unsplash.com/photo-1507525428034-b723cf961d3e?w=1200&q=90',
    },
    {
      'nama': 'Kopi Solong Sigli',
      'kategori': 'Kuliner',
      'deskripsi':
          'Tempat nongkrong kecil-kecilan terbaik untuk menikmati kopi saring khas Aceh dan berinteraksi langsung dengan warga lokal Sigli.',
      'lokasi': 'Pusat Kota Sigli, Pidie',
      'gambar':
          'https://images.unsplash.com/photo-1509042239860-f550ce710b93?w=1200&q=90',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> dataDitampilkan = semuaTempat.where((
      tempat,
    ) {
      if (kategoriTerpilih == 'Semua') return true;
      return tempat['kategori'] == kategoriTerpilih;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'SigliGo',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.amber),
        ),
        backgroundColor: const Color(0xFF1E1E1E),
        centerTitle: true,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Jelajahi Kota Sigli',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const Text(
              'Temukan kuliner legendaris dan wisata tersembunyi',
              style: TextStyle(fontSize: 14, color: Colors.grey),
            ),
            const SizedBox(height: 20),

            // FILTER KATEGORI GELAP KUNING
            Row(
              children: ['Semua', 'Kuliner', 'Wisata'].map((kategori) {
                final bool isSelected = kategoriTerpilih == kategori;
                return Padding(
                  padding: const EdgeInsets.only(right: 8.0),
                  child: FilterChip(
                    label: Text(kategori),
                    selected: isSelected,
                    selectedColor: Colors.amber,
                    checkmarkColor: Colors.black,
                    backgroundColor: const Color(0xFF1E1E1E),
                    labelStyle: TextStyle(
                      color: isSelected ? Colors.black : Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                    onSelected: (bool value) {
                      setState(() {
                        kategoriTerpilih = kategori;
                      });
                    },
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 20),

            // DAFTAR KARTU MODERN (Bebas Error backgroundColor)
            Expanded(
              child: dataDitampilkan.isEmpty
                  ? const Center(
                      child: Text(
                        'Data tidak ditemukan',
                        style: TextStyle(color: Colors.white),
                      ),
                    )
                  : ListView.builder(
                      itemCount: dataDitampilkan.length,
                      itemBuilder: (context, index) {
                        final item = dataDitampilkan[index];
                        return Card(
                          margin: const EdgeInsets.only(bottom: 16),
                          elevation: 0,
                          color: const Color(
                            0xFF1E1E1E,
                          ), // Perbaikan: Menggunakan color, bukan backgroundColor
                          clipBehavior: Clip.antiAlias,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                            side: BorderSide(
                              color: Colors.grey.withAlpha(25),
                              width: 1,
                            ),
                          ),
                          child: InkWell(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      DetailScreen(item: item),
                                ),
                              );
                            },
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Image.network(
                                  item['gambar'],
                                  height: 180,
                                  width: double.infinity,
                                  fit: BoxFit.cover,
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(14.0),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        item['nama'],
                                        style: const TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.white,
                                        ),
                                      ),
                                      const SizedBox(height: 6),
                                      Row(
                                        children: [
                                          const Icon(
                                            Icons.location_on,
                                            size: 14,
                                            color: Colors.amber,
                                          ),
                                          const SizedBox(width: 4),
                                          Text(
                                            item['lokasi'],
                                            style: const TextStyle(
                                              color: Colors.grey,
                                              fontSize: 12,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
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
  final Map<String, dynamic> item;

  const DetailScreen({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F0F0F),
      appBar: AppBar(
        title: Text(
          item['nama'],
          style: const TextStyle(
            color: Colors.amber,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: const Color(0xFF1E1E1E),
        iconTheme: const IconThemeData(color: Colors.amber),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(
              item['gambar'],
              width: double.infinity,
              height: 250,
              fit: BoxFit.cover,
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Label Kategori (Bebas Error Border.solid)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.amber.withAlpha(30),
                      borderRadius: BorderRadius.circular(5),
                      border: Border.all(
                        color: Colors.amber.withAlpha(70),
                        width: 1,
                      ), // Perbaikan: Menggunakan Border.all
                    ),
                    child: Text(
                      item['kategori'].toString().toUpperCase(),
                      style: const TextStyle(
                        color: Colors.amber,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ),
                  const SizedBox(height: 15),
                  Text(
                    item['nama'],
                    style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    item['lokasi'],
                    style: const TextStyle(color: Colors.grey, fontSize: 14),
                  ),
                  const Divider(height: 40, color: Colors.white12),
                  const Text(
                    'Deskripsi Tempat',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.amber,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    item['deskripsi'],
                    style: const TextStyle(
                      fontSize: 15,
                      height: 1.5,
                      color: Colors.white70,
                    ), // Perbaikan: Menggunakan Colors.white70
                  ),
                  const SizedBox(height: 40),

                  // TOMBOL BUKA MAPS UTAMA
                  SizedBox(
                    width: double.infinity,
                    height: 54,
                    child: ElevatedButton.icon(
                      onPressed: () async {
                        final String lokasiSempurna =
                            '${item['nama']} ${item['lokasi']}';
                        final String query = Uri.encodeComponent(
                          lokasiSempurna,
                        );

                        final Uri googleMapsUri = Uri.parse(
                          'https://www.google.com/maps/search/?api=1&query=$query',
                        );

                        final scaffoldMessenger = ScaffoldMessenger.of(context);

                        try {
                          await launchUrl(
                            googleMapsUri,
                            mode: LaunchMode.platformDefault,
                          );
                        } catch (e) {
                          scaffoldMessenger.showSnackBar(
                            const SnackBar(
                              content: Text('Tidak dapat membuka Google Maps'),
                            ),
                          );
                        }
                      },
                      icon: const Icon(Icons.map, color: Colors.black),
                      label: const Text(
                        'Buka Rute Lokasi (Maps)',
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.amber,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
