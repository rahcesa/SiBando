import 'package:flutter/material.dart';
import 'detail_penggalangan_dana_screen.dart';
import 'donasi_selesai_screen.dart';

class DonasiScreen extends StatelessWidget {
  const DonasiScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFDCE5EF),
      appBar: AppBar(
        backgroundColor: const Color(0xFF154A78),
        centerTitle: true,
        automaticallyImplyLeading: false,
        title: const Text(
          'Penggalangan Dana',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(18, 18, 18, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.asset(
                'assets/images/fotobanjirbesar.png',
                height: 170,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(height: 10),

            Row(
              children: [
                const Expanded(
                  child: Text(
                    'Penggalangan Dana untuk Penanganan\nBanjir Besar di Sumatera',
                    style: TextStyle(
                      color: Color(0xFF154A78),
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFD92F2F),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            const DetailPenggalanganDanaScreen(
                              image: 'assets/images/fotobanjirbesar.png',
                              title: 'Banjir Besar',
                              location: 'Sumatera',
                              time: '09 April 2026',
                              status: 'Status : Darurat',
                            ),
                      ),
                    );
                  },
                  child: const Text(
                    'Donasi sekarang',
                    style: TextStyle(color: Colors.white, fontSize: 11),
                  ),
                ),
              ],
            ),

            const Text(
              'Bencana Alam Status : Darurat',
              style: TextStyle(
                color: Color(0xFFD92F2F),
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 18),

            Row(
              children: [
                const Text(
                  'Donasi Aktif',
                  style: TextStyle(
                    color: Color(0xFF154A78),
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Spacer(),
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const DonasiSelesaiScreen(),
                      ),
                    );
                  },
                  child: const Text(
                    'Lihat donasi selesai›',
                    style: TextStyle(
                      color: Color(0xFF35ABC4),
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 10),

            donationItem(
              context,
              image: 'assets/images/fotoangin.png',
              title: 'Puting Beliung Bandung',
              date: '12 November 2025',
              collected: '165 Juta',
              target: 'Target: 220 Juta',
              progress: 0.75,
            ),

            donationItem(
              context,
              image: 'assets/images/fotogempa.png',
              title: 'Gempa bumi Tapanuli Utara',
              date: '23 November 2025',
              collected: '60 Juta',
              target: 'Target: 270 Juta',
              progress: 0.35,
            ),

            donationItem(
              context,
              image: 'assets/images/fotokebakaran.png',
              title: 'Kebakaran Sulawesi Selatan',
              date: '02 November 2025',
              collected: '120 Juta',
              target: 'Target: 180 Juta',
              progress: 0.70,
            ),
          ],
        ),
      ),
    );
  }

  Widget donationItem(
    BuildContext context, {
    required String image,
    required String title,
    required String date,
    required String collected,
    required String target,
    required double progress,
  }) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DetailPenggalanganDanaScreen(
              image: image,
              title: title,
              location: '',
              time: date,
              status: 'Status : Darurat',
            ),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 14),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.asset(
                image,
                width: 95,
                height: 85,
                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(width: 12),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: Color(0xFF154A78),
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  Text(
                    date,
                    style: const TextStyle(
                      color: Color(0xFF154A78),
                      fontSize: 11,
                    ),
                  ),

                  const SizedBox(height: 8),

                  ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: LinearProgressIndicator(
                      value: progress,
                      minHeight: 10,
                      backgroundColor: const Color(0xFFD9D9D9),
                      valueColor: const AlwaysStoppedAnimation(
                        Color(0xFF35ABC4),
                      ),
                    ),
                  ),

                  const SizedBox(height: 6),

                  Row(
                    children: [
                      Text(
                        collected,
                        style: const TextStyle(
                          color: Color(0xFF154A78),
                          fontSize: 11,
                        ),
                      ),
                      const Spacer(),
                      Text(
                        target,
                        style: const TextStyle(
                          color: Color(0xFF154A78),
                          fontSize: 11,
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
  }
}
