import 'package:flutter/material.dart';
import 'bukti_penyaluran_dana_screen.dart';

class DonasiSelesaiScreen extends StatelessWidget {
  const DonasiSelesaiScreen({super.key});

  final List<Map<String, String>> data = const [
    {
      'image': 'assets/images/fotogempa.png',
      'title': 'Gempa bumi di Lombok',
      'date': '20 Februari 2025',
      'icon': 'assets/images/icon_gempa.png',
    },
    {
      'image': 'assets/images/fotobanjir.png',
      'title': 'Banjir di Demak',
      'date': '17 Maret 2025',
      'icon': 'assets/images/icon_banjir.png',
    },
    {
      'image': 'assets/images/fotolongsor.png',
      'title': 'Tanah Longsor di Sukabumi',
      'date': '05 Desember 2024',
      'icon': 'assets/images/icon_longsor.png',
    },
    {
      'image': 'assets/images/fotokebakaran.png',
      'title': 'Kebakaran hutan di Riau',
      'date': '20 Agustus 2025',
      'icon': 'assets/images/icon_kebakaran.png',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: const Color(0xFF154A78),
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Donasi Selesai',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: Colors.white,
          onPressed: () => Navigator.pop(context),
        ),
      ),

      body: ListView.builder(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
        itemCount: data.length,
        itemBuilder: (context, index) {
          final item = data[index];

          return Container(
            margin: const EdgeInsets.only(bottom: 20),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFD4DEEA),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(7),
                  child: Image.asset(
                    item['image']!,
                    width: 78,
                    height: 78,
                    fit: BoxFit.cover,
                  ),
                ),

                const SizedBox(width: 10),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item['title']!,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Color(0xFF154A78),
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 4),

                      const Text(
                        'Tanggal penyaluran dana :',
                        style: TextStyle(
                          color: Color(0xFF154A78),
                          fontSize: 11,
                        ),
                      ),

                      const SizedBox(height: 4),

                      Text(
                        item['date']!,
                        style: const TextStyle(
                          color: Color(0xFF154A78),
                          fontSize: 11,
                        ),
                      ),

                      const SizedBox(height: 18),

                      Row(
                        children: [
                          const Text(
                            'Status : Selesai',
                            style: TextStyle(
                              color: Color(0xFF0B7A20),
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const Spacer(),

                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      BuktiPenyaluranDanaScreen(
                                        image: item['image']!,
                                        title: item['title']!,
                                        location: 'Lombok Timur, Lombok Utara',
                                        date: item['date']!,
                                      ),
                                ),
                              );
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 7,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(0xFF35ABC4),
                                borderRadius: BorderRadius.circular(8),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.18),
                                    blurRadius: 4,
                                    offset: const Offset(0, 3),
                                  ),
                                ],
                              ),
                              child: const Text(
                                'Lihat Bukti',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(width: 8),

                Padding(
                  padding: const EdgeInsets.only(top: 28),
                  child: Image.asset(item['icon']!, width: 38, height: 38),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
