import 'package:flutter/material.dart';
import 'detail_donasi_screen.dart';

class DetailPenggalanganDanaScreen extends StatelessWidget {
  final String image;
  final String title;
  final String location;
  final String time;
  final String status;

  const DetailPenggalanganDanaScreen({
    super.key,
    required this.image,
    required this.title,
    required this.location,
    required this.time,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFDCE5EF),
      body: Stack(
        children: [
          Image.asset(
            image,
            width: double.infinity,
            height: 320,
            fit: BoxFit.cover,
          ),

          Container(
            width: double.infinity,
            height: 320,
            color: Colors.black.withOpacity(0.45),
          ),

          SafeArea(
            child: IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () => Navigator.pop(context),
            ),
          ),

          const SafeArea(
            child: Padding(
              padding: EdgeInsets.only(top: 18),
              child: Center(
                child: Text(
                  'Detail Penggalangan Dana',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
              ),
            ),
          ),

          Positioned(
            top: 280,
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              padding: const EdgeInsets.all(22),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(22),
                  topRight: Radius.circular(22),
                ),
              ),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Penggalangan Dana untuk Penanganan $title di $location',
                      style: const TextStyle(
                        color: Color(0xFF154A78),
                        fontWeight: FontWeight.bold,
                        fontSize: 17,
                      ),
                    ),

                    const SizedBox(height: 6),

                    Row(
                      children: const [
                        Text(
                          'Bencana Alam ',
                          style: TextStyle(color: Color(0xFF154A78)),
                        ),
                        Text(
                          'Status : Darurat',
                          style: TextStyle(
                            color: Color(0xFFD92F2F),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 6),

                    const Text(
                      'Waktu Donasi : 09 April 2026 sampai 19 April 2026',
                      style: TextStyle(color: Color(0xFF154A78), fontSize: 12),
                    ),

                    const SizedBox(height: 18),

                    ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: LinearProgressIndicator(
                        value: 0.935,
                        minHeight: 12,
                        backgroundColor: Color(0xFFD9D9D9),
                        valueColor: AlwaysStoppedAnimation(Color(0xFF35ABC4)),
                      ),
                    ),

                    const SizedBox(height: 8),

                    Row(
                      children: const [
                        Text(
                          'Rp.187.000.000',
                          style: TextStyle(
                            color: Color(0xFF154A78),
                            fontSize: 12,
                          ),
                        ),
                        Spacer(),
                        Text(
                          'Target: Rp200.000.000',
                          style: TextStyle(
                            color: Color(0xFF154A78),
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 18),

                    const Text(
                      'Deskripsi',
                      style: TextStyle(
                        color: Color(0xFF154A78),
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),

                    const SizedBox(height: 8),

                    Text(
                      '$title terjadi di kawasan $location. Akibat hujan deras yang menyebabkan tebing runtuh dan material menutup akses jalan utama.',
                      style: const TextStyle(
                        color: Color(0xFF154A78),
                        height: 1.5,
                      ),
                    ),

                    const SizedBox(height: 18),

                    const Text(
                      'Rencana penggunaan dana',
                      style: TextStyle(
                        color: Color(0xFF154A78),
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),

                    const SizedBox(height: 10),

                    fundRow('Logistik & Makanan', '25%', Icons.local_dining),
                    fundRow('Obat-obatan', '25%', Icons.medical_services),
                    fundRow('Air Bersih', '25%', Icons.water_drop),
                    fundRow('Tempat Penampungan', '25%', Icons.home),

                    const SizedBox(height: 18),

                    SizedBox(
                      width: double.infinity,
                      height: 56,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFD92F2F),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => DetailDonasiScreen(
                                image: image,
                                title:
                                    'Penggalangan Dana untuk Penanganan $title di $location',
                                status: 'Status : Darurat',
                              ),
                            ),
                          );
                        },
                        child: const Text(
                          'Donasi Sekarang',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget fundRow(String text, String percent, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
              decoration: BoxDecoration(
                color: const Color(0xFF154A78),
                borderRadius: BorderRadius.circular(5),
              ),
              child: Row(
                children: [
                  Icon(icon, color: Colors.white, size: 18),
                  const SizedBox(width: 8),
                  Text(text, style: const TextStyle(color: Colors.white)),
                ],
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 9),
              decoration: BoxDecoration(
                color: const Color(0xFF154A78),
                borderRadius: BorderRadius.circular(5),
              ),
              child: Text(
                percent,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
