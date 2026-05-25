import 'package:flutter/material.dart';
import 'daftar_donatur_screen.dart';

class DetailDonasiTerkumpulScreen extends StatelessWidget {
  const DetailDonasiTerkumpulScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFDCE5EF),
      appBar: AppBar(
        backgroundColor: const Color(0xFF154A78),
        centerTitle: true,
        automaticallyImplyLeading: false,
        title: const Text(
          'Detail Donasi',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(
                    'assets/images/fotolongsor.png',
                    width: 100,
                    height: 100,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(width: 14),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Penggalangan Dana untuk Penanganan Tanah longsor di Sumedang',
                        style: TextStyle(
                          color: Color(0xFF154A78),
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                      Text(
                        'Bencana Alam Status : Darurat',
                        style: TextStyle(
                          color: Color(0xFFD92F2F),
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'Periode penggalangan dana:\n09 April 2026 - 19 April 2026',
                        style: TextStyle(
                          color: Color(0xFF154A78),
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 36),

            const Text(
              'Total donasi yang terkumpul',
              style: TextStyle(
                color: Color(0xFF154A78),
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 14),

            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: const LinearProgressIndicator(
                value: 0.945,
                minHeight: 13,
                backgroundColor: Color(0xFFD9D9D9),
                valueColor: AlwaysStoppedAnimation(Color(0xFF35ABC4)),
              ),
            ),

            const SizedBox(height: 8),

            Row(
              children: const [
                Text(
                  'Rp.189.000.000',
                  style: TextStyle(color: Color(0xFF154A78), fontSize: 12),
                ),
                Spacer(),
                Text(
                  'Target: Rp200.000.000',
                  style: TextStyle(color: Color(0xFF154A78), fontSize: 12),
                ),
              ],
            ),

            Align(
              alignment: Alignment.centerRight,
              child: GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const DaftarDonaturScreen(),
                    ),
                  );
                },
                child: const Text(
                  'Daftar donatur ›',
                  style: TextStyle(
                    color: Color(0xFF154A78),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 34),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFFCAD8E8),
                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.16),
                    blurRadius: 5,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Rincian penggunaan dana',
                    style: TextStyle(
                      color: Color(0xFF154A78),
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 18),
                  fundItem(Icons.local_dining, 'Logistik & Makanan', '25%'),
                  fundItem(Icons.medical_services, 'Obat-obatan', '25%'),
                  fundItem(Icons.water_drop, 'Air Bersih', '25%'),
                  fundItem(Icons.home, 'Tempat Penampungan', '25%'),
                ],
              ),
            ),

            const SizedBox(height: 26),

            const Text(
              'Penyaluran dana dimulai: 18 Desember 2025',
              style: TextStyle(
                color: Color(0xFF154A78),
                fontWeight: FontWeight.bold,
              ),
            ),

            const Spacer(),

            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFD92F2F),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(9),
                  ),
                ),
                onPressed: () {
                  Navigator.popUntil(context, (route) => route.isFirst);
                },
                child: const Text(
                  'Kembali ke Halaman Donasi',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget fundItem(IconData icon, String title, String percent) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Colors.white54)),
      ),
      child: Row(
        children: [
          Icon(icon, color: Color(0xFF154A78), size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(color: Color(0xFF154A78), fontSize: 15),
            ),
          ),
          Text(
            percent,
            style: const TextStyle(color: Color(0xFF154A78), fontSize: 15),
          ),
        ],
      ),
    );
  }
}
